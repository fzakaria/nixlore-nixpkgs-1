From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] starship: refactor, move to by-name, etc
Date: Thu, 17 Apr 2025 04:03:14 +0000
Message-ID: <399355.rc2048193504@nixpkgs.nixlore.dev>
In-Reply-To: <399355.rc2048070016@nixpkgs.nixlore.dev>
References: <399355@nixpkgs.nixlore.dev> <399355.rc2048070016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399355#discussion_r2048193504
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starship/package.nix b/pkgs/by-name/st/starship/package.nix
> @@ -28,17 +26,6 @@ rustPlatform.buildRustPackage rec {
>      cmake
>    ];
>  
> -  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [

had to add back Cocoa tho, seems like x86_64 darwin needs it
