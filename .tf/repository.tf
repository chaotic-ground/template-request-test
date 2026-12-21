module "repo" {
  source = "git::https://github.com/chaotic-ground/terraform-github-chaotic-repository?ref=v1.0.1"

  name        = "template-request-test"
  description = ""
  required_checks = [
    "actionlint",
    "no-long-comments",
    "repository-only",
    "rumdl",
    "semantic-pull-request",
    "taplo",
    "typos",
    "yamllint",
    "zizmor",
  ]
  github_actions = var.github_actions
}

import {
  id = "template-request-test"
  to = module.repo.github_repository.this
}
import {
  for_each = var.github_actions ? {} : { alerts = 0 }
  id       = "template-request-test"
  to       = module.repo.github_repository_vulnerability_alerts.this[each.value]
}
import {
  id = "template-request-test:30169052"
  to = module.repo.github_repository_ruleset.default
}
