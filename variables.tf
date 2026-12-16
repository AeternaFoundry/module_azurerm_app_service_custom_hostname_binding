variable "app_service_custom_hostname_bindings" {
  description = <<EOT
Map of app_service_custom_hostname_bindings, attributes below
Required:
    - app_service_name
    - hostname
    - resource_group_name
Optional:
    - ssl_state
    - thumbprint
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    app_service_name    = string
    hostname            = string
    resource_group_name = string
    ssl_state           = optional(string)
    thumbprint          = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.app_service_custom_hostname_bindings : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.app_service_custom_hostname_bindings : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.app_service_custom_hostname_bindings : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.app_service_custom_hostname_bindings : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.app_service_custom_hostname_bindings : (
        v.ssl_state == null || (contains(["IpBasedEnabled", "SniEnabled"], v.ssl_state))
      )
    ])
    error_message = "must be one of: \"IpBasedEnabled\", \"SniEnabled\""
  }
  validation {
    condition = alltrue([
      for k, v in var.app_service_custom_hostname_bindings : (
        v.thumbprint == null || (length(v.thumbprint) > 0)
      )
    ])
    error_message = "must not be empty"
  }
}

