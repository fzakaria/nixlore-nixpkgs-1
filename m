From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treefmt: add configuration wrappers
Date: Tue, 18 Mar 2025 13:28:24 +0000
Message-ID: <390147.rc2001050977@nixpkgs.nixlore.dev>
In-Reply-To: <390147.rc2000356859@nixpkgs.nixlore.dev>
References: <390147@nixpkgs.nixlore.dev> <390147.rc2000356859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390147#discussion_r2001050977
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treefmt/package.nix b/pkgs/by-name/tr/treefmt/package.nix
> @@ -27,13 +29,46 @@ buildGoModule rec {
> [...]
> +
> +      # Inputs
> +
> +      - `name`: `String` (default `"treefmt-configured"`)
> +      - `settings`: `Module` (default `{ }`)
> +      - `runtimeInputs`: `[Derivation]` (default `[ ]`)
> +    */
> +    wrapWithConfig = callPackage ./wrap-config.nix { };

Thanks, much better.
