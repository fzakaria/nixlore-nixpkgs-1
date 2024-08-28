From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/foot: init
Date: Wed, 28 Aug 2024 12:43:36 +0000
Message-ID: <333390.rc1734608797@nixpkgs.nixlore.dev>
In-Reply-To: <333390.patch.89f10dc1a8b5@nixpkgs.nixlore.dev>
References: <333390@nixpkgs.nixlore.dev> <333390.patch.89f10dc1a8b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333390#discussion_r1734608797
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/foot/default.nix b/nixos/modules/programs/foot/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +      '';
> +    };
> +
> +    theme = lib.mkOption {
> +      type = with lib.types; nullOr str;
> +      default = null;
> +      description = ''
> +        Include theme from https://codeberg.org/dnkl/foot/src/branch/master/themes.

- make the link clickable
- `include` is an implementation detail so it should not be in the description.
```suggestion
        Theme name.  Check <https://codeberg.org/dnkl/foot/src/branch/master/themes> for available themes.
```
