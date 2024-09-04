From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add Chirpstack packages
Date: Wed, 04 Sep 2024 20:27:47 +0000
Message-ID: <298209.rc1744373583@nixpkgs.nixlore.dev>
In-Reply-To: <298209.rc1742625338@nixpkgs.nixlore.dev>
References: <298209@nixpkgs.nixlore.dev> <298209.rc1742625338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298209#discussion_r1744373583
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chirpstack-concentratord/package.nix b/pkgs/by-name/ch/chirpstack-concentratord/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +  stdenv,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  gitUpdater,
> +  protobuf,
> +}:
> +let
> +  libloragw-sx1301 = stdenv.mkDerivation rec {

Done. I've packaged them as three individual libs.
