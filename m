From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nh: init
Date: Mon, 11 Mar 2024 08:41:46 +0000
Message-ID: <294923.rc1519324966@nixpkgs.nixlore.dev>
In-Reply-To: <294923.patch.1d84c76f5c4f@nixpkgs.nixlore.dev>
References: <294923@nixpkgs.nixlore.dev> <294923.patch.1d84c76f5c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294923#discussion_r1519324966
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
> @@ -0,0 +1,93 @@
> [...]
> +, lib
> +, pkgs
> +, ...
> +}: {
> +  meta.maintainers = [ lib.maintainers.viperML ];
> +
> +  options.programs.nh = {
> +    enable = lib.mkEnableOption (lib.mdDoc "Yet another nix cli helper.");

```suggestion
    enable = lib.mkEnableOption (lib.mdDoc "Yet another Nix CLI helper.");
```
