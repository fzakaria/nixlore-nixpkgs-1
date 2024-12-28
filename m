From: "quinneden" <quinneden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] thorium: init at 126.0.6478.231
Date: Sat, 28 Dec 2024 11:28:29 +0000
Message-ID: <366956.rc1898893569@nixpkgs.nixlore.dev>
In-Reply-To: <366956.rc1896904414@nixpkgs.nixlore.dev>
References: <366956@nixpkgs.nixlore.dev> <366956.rc1896904414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366956#discussion_r1898893569
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thorium/package.nix b/pkgs/by-name/th/thorium/package.nix
> @@ -0,0 +1,40 @@
> +{
> +  stdenv,
> +  fetchurl,
> +  undmg,
> +  lib,
> +}:
> +stdenv.mkDerivation (finalAttrs: rec {

> @quinneden Is this marked as resolved by accident? There seems no further changes uploaded nor comments explaining the decision.

Yes, my apologies.
