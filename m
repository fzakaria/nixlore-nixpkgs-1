From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] net-tools: rename from nettools
Date: Sat, 14 Jun 2025 10:43:57 +0000
Message-ID: <416056.rc2146816219@nixpkgs.nixlore.dev>
In-Reply-To: <416056.rc2146684145@nixpkgs.nixlore.dev>
References: <416056@nixpkgs.nixlore.dev> <416056.rc2146684145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416056#discussion_r2146816219
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gnutls/default.nix b/pkgs/development/libraries/gnutls/default.nix
> @@ -163,7 +163,7 @@ stdenv.mkDerivation rec {
>      ]
>      ++ lib.optionals doCheck [
>        which
> -      nettools

So https://github.com/NixOS/cabal2nix/pull/661 , then bump cabal2nix, then wait for the haskell packages to get updated, and then I can merge this PR?
