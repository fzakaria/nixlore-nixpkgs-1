From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghostty: add wrapper with configuration
Date: Thu, 20 Feb 2025 13:59:39 +0000
Message-ID: <383645.rc1963619270@nixpkgs.nixlore.dev>
In-Reply-To: <383645.patch.3f4e05d88252@nixpkgs.nixlore.dev>
References: <383645@nixpkgs.nixlore.dev> <383645.patch.3f4e05d88252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383645#discussion_r1963619270
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ghostty.nix b/nixos/modules/programs/ghostty.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +    package = lib.mkPackageOption pkgs "ghostty" { };
> +
> +    settings = lib.mkOption {
> +      type = with lib.types; attrsOf (either singleLineStr (listOf singleLineStr));
> +      default = { };
> +      description = ''
> +        Configuration for ghostty terminal emulator. See https://ghostty.org/docs/config/reference for details.

```suggestion
        Configuration for ghostty terminal emulator. See <https://ghostty.org/docs/config/reference> for details.
```
