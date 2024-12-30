From: "lylythechosenone" <lylythechosenone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craft-docs: init at 2.8.8
Date: Mon, 30 Dec 2024 00:21:02 +0000
Message-ID: <359102.rc1899215998@nixpkgs.nixlore.dev>
In-Reply-To: <359102.rc1899202371@nixpkgs.nixlore.dev>
References: <359102@nixpkgs.nixlore.dev> <359102.rc1899202371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359102#discussion_r1899215998
X-GitHub-Login: lylythechosenone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/craft-docs/package.nix b/pkgs/by-name/cr/craft-docs/package.nix
> @@ -0,0 +1,44 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchurl,
> +  undmg,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {

Good to know. I made this by copying and pasting from another package before I understood nix very well, so I'm sure I got a bunch wrong.
