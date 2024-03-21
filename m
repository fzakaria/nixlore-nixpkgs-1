From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/55] terraform-providers: update 2024-03-21
Date: Thu, 21 Mar 2024 07:25:40 +0000
Message-ID: <297639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297639
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Automatic update by [update-terraform-providers](https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/update-terraform-providers.yml) action.

https://github.com/NixOS/nixpkgs/actions/runs/8370642541

These providers failed to update:
```
terraform-provider-aws.log
terraform-provider-azurerm.log
terraform-provider-cloudfoundry.log
terraform-provider-selectel.log
```

Check that all providers build with:
```
@ofborg build opentofu.full
```
If there is more than ten commits in the PR `ofborg` won't build it automatically and you will need to use the above command.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/297639
base-commit: eb7e2246c4cc644b997aba30bb4b430dc110bd5e
