variable "spring_cloud_accelerators" {
  description = <<EOT
Map of spring_cloud_accelerators, attributes below
Required:
    - name
    - spring_cloud_service_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    name                    = string
    spring_cloud_service_id = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_accelerators : (
        contains(["default"], v.name)
      )
    ])
    error_message = "must be one of: \"default\""
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

