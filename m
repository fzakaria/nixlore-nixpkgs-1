From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/41] terraform-providers: update 2024-04-04
Date: Thu, 04 Apr 2024 07:57:19 +0000
Message-ID: <301471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301471
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Automatic update by [update-terraform-providers](https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/update-terraform-providers.yml) action.

https://github.com/NixOS/nixpkgs/actions/runs/8550632839

These providers failed to update:
```
terraform-provider-aws.log
terraform-provider-azurerm.log
terraform-provider-cloudfoundry.log
terraform-provider-yandex.log
```

Check that all providers build with:
```
@ofborg build opentofu.full
```
If there is more than ten commits in the PR `ofborg` won't build it automatically and you will need to use the above command.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/301471
base-commit: 5b82d9a4456056deb5faebe8131bb62e969e2c66
