From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/49] terraform-providers: update 2023-11-15
Date: Wed, 15 Nov 2023 01:25:01 +0000
Message-ID: <267571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267571
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Automatic update by [update-terraform-providers](https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/update-terraform-providers.yml) action.

https://github.com/NixOS/nixpkgs/actions/runs/6871156693

These providers failed to update:
```
terraform-provider-dhall.log
```

Check that all providers build with:
```
@ofborg build terraform.full
```
If there is more than ten commits in the PR `ofborg` won't build it automatically and you will need to use the above command.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/267571
base-commit: 4e904232543c886393d510c48b829143878725f5
