From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] net-tools: rename from nettools
Date: Sat, 14 Jun 2025 07:37:56 +0000
Message-ID: <416056.rc2146688816@nixpkgs.nixlore.dev>
In-Reply-To: <416056.rc2146684145@nixpkgs.nixlore.dev>
References: <416056@nixpkgs.nixlore.dev> <416056.rc2146684145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416056#discussion_r2146688816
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

Ideally we can remove the package if it's broken, so I don't have to worry about cabal2nix backward/future-compatibility.
