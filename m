From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nh: init
Date: Mon, 11 Mar 2024 09:13:34 +0000
Message-ID: <294923.rc1519364756@nixpkgs.nixlore.dev>
In-Reply-To: <294923.patch.1d84c76f5c4f@nixpkgs.nixlore.dev>
References: <294923@nixpkgs.nixlore.dev> <294923.patch.1d84c76f5c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294923#discussion_r1519364756
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
> @@ -0,0 +1,93 @@
> [...]
> +, ...
> +}: {
> +  meta.maintainers = [ lib.maintainers.viperML ];
> +
> +  options.programs.nh = {
> +    enable = lib.mkEnableOption (lib.mdDoc "Yet another Nix CLI helper.");
> +
> +    package = lib.mkPackageOptionMD pkgs "nh" { };

```suggestion
    package = lib.mkPackageOption pkgs "nh" { };
```
same reasoning
