From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] activemq: 6.1.2 -> 6.1.3
Date: Tue, 24 Sep 2024 15:13:31 +0000
Message-ID: <343794.rc1773566201@nixpkgs.nixlore.dev>
In-Reply-To: <343794.patch.b0a499578ca1@nixpkgs.nixlore.dev>
References: <343794@nixpkgs.nixlore.dev> <343794.patch.b0a499578ca1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343794#discussion_r1773566201
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/activemq/package.nix b/pkgs/by-name/ac/activemq/package.nix
> @@ -0,0 +1,38 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchurl,
> +}:
> +
> +stdenvNoCC.mkDerivation rec {

Could you define `version` with `let ~ in` to remove `rec` ? (ref: https://nix.dev/guides/best-practices#recursive-attribute-set-rec)
