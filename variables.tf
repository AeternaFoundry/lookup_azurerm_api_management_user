variable "api_management_user_lookup" {
  description = <<EOT
Map of api_management_user_lookup, attributes below
Required:
    - api_management_name
    - resource_group_name
    - user_id
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    api_management_name = string
    resource_group_name = string
    user_id             = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.api_management_user_lookup : (
        can(regex("(^([a-zA-Z0-9-]{1,80})$)", v.user_id))
      )
    ])
    error_message = "[from validate.ApiManagementUserName: must match (^([a-zA-Z0-9-]{1,80})$)]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_user_lookup : (
        can(regex("^[0-9a-zA-Z-]{1,50}$", v.api_management_name))
      )
    ])
    error_message = "[from validate.ApiManagementServiceName: must match ^[0-9a-zA-Z-]{1,50}$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_user_lookup : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_user_lookup : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_user_lookup : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_user_lookup : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

