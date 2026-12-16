variable "database_migration_projects" {
  description = <<EOT
Map of database_migration_projects, attributes below
Required:
    - location
    - name
    - resource_group_name
    - service_name
    - source_platform
    - target_platform
Optional:
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    location            = string
    name                = string
    resource_group_name = string
    service_name        = string
    source_platform     = string
    target_platform     = string
    tags                = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.database_migration_projects : (
        can(regex("^^[a-zA-Z0-9][a-zA-Z0-9\\-_.]+$*$", v.name))
      )
    ])
    error_message = "must start with letters/numbers and can contain letters, numbers, underscores, dashes and periods"
  }
  validation {
    condition = alltrue([
      for k, v in var.database_migration_projects : (
        can(regex("^^[a-zA-Z0-9][a-zA-Z0-9\\-_.]+$*$", v.service_name))
      )
    ])
    error_message = "must start with letters/numbers and can contain letters, numbers, underscores, dashes and periods"
  }
  validation {
    condition = alltrue([
      for k, v in var.database_migration_projects : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.database_migration_projects : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.database_migration_projects : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.database_migration_projects : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.database_migration_projects : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.database_migration_projects : (
        contains(["MongoDb", "MySQL", "PostgreSql", "SQL", "Unknown"], v.source_platform)
      )
    ])
    error_message = "must be one of: \"MongoDb\", \"MySQL\", \"PostgreSql\", \"SQL\", \"Unknown\""
  }
  validation {
    condition = alltrue([
      for k, v in var.database_migration_projects : (
        contains(["AzureDbForMySql", "AzureDbForPostgreSql", "MongoDb", "SQLDB", "SQLMI", "Unknown"], v.target_platform)
      )
    ])
    error_message = "must be one of: \"AzureDbForMySql\", \"AzureDbForPostgreSql\", \"MongoDb\", \"SQLDB\", \"SQLMI\", \"Unknown\""
  }
  validation {
    condition = alltrue([
      for k, v in var.database_migration_projects : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

