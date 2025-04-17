From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] starship: refactor, move to by-name, etc
Date: Thu, 17 Apr 2025 02:02:36 +0000
Message-ID: <399355.rc2048070016@nixpkgs.nixlore.dev>
In-Reply-To: <399355.patch.d541468dfd1d@nixpkgs.nixlore.dev>
References: <399355@nixpkgs.nixlore.dev> <399355.patch.d541468dfd1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399355#discussion_r2048070016
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starship/package.nix b/pkgs/by-name/st/starship/package.nix
> @@ -28,17 +26,6 @@ rustPlatform.buildRustPackage rec {
>      cmake
>    ];
>  
> -  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [

Could you please explain why it's not required anymore? Just curious
