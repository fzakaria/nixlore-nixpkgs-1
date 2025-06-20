From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] net-tools: rename from nettools
Date: Fri, 20 Jun 2025 11:26:23 +0000
Message-ID: <416056.rc2158735576@nixpkgs.nixlore.dev>
In-Reply-To: <416056.rc2146684145@nixpkgs.nixlore.dev>
References: <416056@nixpkgs.nixlore.dev> <416056.rc2146684145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416056#discussion_r2158735576
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gnutls/default.nix b/pkgs/development/libraries/gnutls/default.nix
> @@ -163,7 +163,7 @@ stdenv.mkDerivation rec {
>      ]
>      ++ lib.optionals doCheck [
>        which
> -      nettools

I think you would need to run `maintainers/scripts/haskell/regenerate-hackage-packages.sh --fast` as well. Otherwise we still have the manual changes you made to the automatically generated file.
