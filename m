From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/83] terraform-providers: update 2024-09-09
Date: Mon, 09 Sep 2024 13:39:28 +0000
Message-ID: <340785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340785
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Automatic update by [update-terraform-providers](https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/update-terraform-providers.yml) action.

https://github.com/NixOS/nixpkgs/actions/runs/10773222582

These providers failed to update:
```
terraform-provider-acme.log
terraform-provider-auth0.log
terraform-provider-avi.log
terraform-provider-aviatrix.log
terraform-provider-aws.log
terraform-provider-azuread.log
terraform-provider-azurerm.log
terraform-provider-azurestack.log
terraform-provider-baiducloud.log
terraform-provider-bigip.log
terraform-provider-bitbucket.log
terraform-provider-bitwarden.log
terraform-provider-brightbox.log
terraform-provider-buildkite.log
terraform-provider-checkly.log
terraform-provider-ciscoasa.log
terraform-provider-cloudamqp.log
terraform-provider-cloudfoundry.log
terraform-provider-dexidp.log
terraform-provider-gitlab.log
terraform-provider-sentry.log
terraform-provider-utils.log
```

Check that all providers build with:
```
@ofborg build opentofu.full
```
If there is more than ten commits in the PR `ofborg` won't build it automatically and you will need to use the above command.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/340785
base-commit: dbb882849cd8e5acb99108152948b791e00826f8
