From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weidu: add mainProgram and cleanups
Date: Tue, 01 Jul 2025 08:33:05 +0000
Message-ID: <421419.rc2176831376@nixpkgs.nixlore.dev>
In-Reply-To: <421419.patch.9b5edc3c8574@nixpkgs.nixlore.dev>
References: <421419@nixpkgs.nixlore.dev> <421419.patch.9b5edc3c8574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421419#discussion_r2176831376
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elkhound/package.nix b/pkgs/by-name/el/elkhound/package.nix
> @@ -32,6 +32,8 @@ stdenv.mkDerivation rec {
>      perl
>    ];
>  
> +  cmakeFlags = [ "-Wno-dev" ]; # it vomits warnings that only upstream cares about

Are they not useful in Nix build logs?
