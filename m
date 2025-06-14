From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] net-tools: rename from nettools
Date: Sat, 14 Jun 2025 09:11:19 +0000
Message-ID: <416056.rc2146782129@nixpkgs.nixlore.dev>
In-Reply-To: <416056.rc2146684145@nixpkgs.nixlore.dev>
References: <416056@nixpkgs.nixlore.dev> <416056.rc2146684145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416056#discussion_r2146782129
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

We can't really remove individual packages AFAIK. But if it's broken anyway, I think it should be fine to just remove that entire line for `liquid-fixpoint` in cabal2nix (?). And if somebody wants to unbreak it, I guess they can add the relevant overrides in nixpkgs instead in the future.
