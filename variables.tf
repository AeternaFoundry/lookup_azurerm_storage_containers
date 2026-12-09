variable "storage_containers_lookup" {
  description = <<EOT
Map of storage_containers_lookup, attributes below
Required:
    - storage_account_id
Optional:
    - name_prefix
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    storage_account_id = string
    name_prefix        = optional(string)
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.storage_containers_lookup : (
        v.name_prefix == null || (length(v.name_prefix) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

