From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winbox: 3.40 -> 3.41
Date: Wed, 24 Jul 2024 12:27:22 +0000
Message-ID: <329618.rc1689698506@nixpkgs.nixlore.dev>
In-Reply-To: <329618.patch.3b1674a4110a@nixpkgs.nixlore.dev>
References: <329618@nixpkgs.nixlore.dev> <329618.patch.3b1674a4110a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329618#discussion_r1689698506
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/winbox/default.nix b/pkgs/tools/admin/winbox/default.nix
> @@ -10,15 +10,15 @@ let
> [...]
>    executable = fetchurl (if (wine.meta.mainProgram == "wine64") then {
>      url = "https://download.mikrotik.com/routeros/winbox/${version}/winbox64.exe";
> -    sha256 = "1dxny1qmq4pmdn40j9zk461p3qwwjin5d18ajhczrnqrcr2v1xwi";
> +    sha256 = "sha256-i8Ps8fNZUmAOyxo4DDjIjp1jwIGjIgT9CU1YgjAHC/Y=";
>    } else {
>      url = "https://download.mikrotik.com/routeros/winbox/${version}/winbox.exe";
> -    sha256 = "11vmdkwi38y7wkdkgsqpfs4l2bdaj9yg6c8wlgfzp91227gjn5li";
> +    sha256 = "sha256-NypSEC5YKpqldlkSIRFtWVD4xJZcjGcfjnphSg70wmE=";

```suggestion
    hash = "sha256-NypSEC5YKpqldlkSIRFtWVD4xJZcjGcfjnphSg70wmE=";
```
