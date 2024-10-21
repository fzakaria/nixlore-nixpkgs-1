From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/apple-touchbar: init module
Date: Mon, 21 Oct 2024 13:34:45 +0000
Message-ID: <350219.rc1808838535@nixpkgs.nixlore.dev>
In-Reply-To: <350219.patch.02c4b8f1ae18@nixpkgs.nixlore.dev>
References: <350219@nixpkgs.nixlore.dev> <350219.patch.02c4b8f1ae18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350219#discussion_r1808838535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/apple-touchbar.nix b/nixos/modules/hardware/apple-touchbar.nix
> @@ -0,0 +1,48 @@
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +
> +with lib;

```suggestion
```
we don't want to do that anymore
