From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Fri, 03 Jan 2025 18:50:24 +0000
Message-ID: <369283.rc1902071143@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1902062531@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1902062531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1902071143
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-typst-package.nix b/pkgs/build-support/build-typst-package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  ...
> +}@attrs:
> +let
> +  typstPkgPrefix = "typst-package";
> +in
> +stdenvNoCC.mkDerivation (
> +  attrs
> +  // (with attrs; rec {

That `rec` in particular is doing nothing. https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1902049807
