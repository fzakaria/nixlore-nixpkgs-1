From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Thu, 17 Oct 2024 09:22:45 +0000
Message-ID: <285660.rc1804420597@nixpkgs.nixlore.dev>
In-Reply-To: <285660.patch.d4a8dd84ba6d@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev> <285660.patch.d4a8dd84ba6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#discussion_r1804420597
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xppen.nix b/nixos/modules/programs/xppen.nix
> @@ -0,0 +1,42 @@
> [...]
> +let
> +  cfg = config.programs.xppen;
> +in
> +
> +{
> +  options.programs.xppen = {
> +    enable = lib.mkEnableOption "XPPen PenTablet application";
> +    package = lib.mkPackageOption pkgs "xppen" { };

```suggestion
    package = lib.mkPackageOption pkgs "xppen_3" { };
```
