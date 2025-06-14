From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] net-tools: rename from nettools
Date: Sat, 14 Jun 2025 07:35:00 +0000
Message-ID: <416056.rc2146684145@nixpkgs.nixlore.dev>
In-Reply-To: <416056.patch.39c01d22bf5f@nixpkgs.nixlore.dev>
References: <416056@nixpkgs.nixlore.dev> <416056.patch.39c01d22bf5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416056#discussion_r2146684145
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

@maralorn it looks like liquid-fixpoint is already marked as broken in https://github.com/zimbatm/nixpkgs/blob/4442a92514a1ae88e81d5969f4b43298735f0404/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml#L3646

Are those still being generated and pushed to nixpkgs?
