From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Sun, 31 Aug 2025 01:36:44 +0000
Message-ID: <306767.rc2312178877@nixpkgs.nixlore.dev>
In-Reply-To: <306767.patch.cad17194fe73@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev> <306767.patch.cad17194fe73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#discussion_r2312178877
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +      `$HOME/.local/share/perfectdark/data/pd.${romID}.z64` to launch
> +      the game.
> +
> +      Though `ntsc-final` is the recommended default, you can change
> +      the ROM variant of this game with an expression like this:
> +
> +      ```nix
> +        perfect_dark.override { romID = "jpn-final" }

```suggestion
        perfect_dark.override { romID = "jpn-final"; }
```

Snippet typo
