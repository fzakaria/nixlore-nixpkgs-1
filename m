From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: drop `darwinMinVersionHook` for macOS < 11
Date: Fri, 03 Jan 2025 23:55:56 +0000
Message-ID: <370693.rc1902242451@nixpkgs.nixlore.dev>
In-Reply-To: <370693.rc1902240393@nixpkgs.nixlore.dev>
References: <370693@nixpkgs.nixlore.dev> <370693.rc1902240393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370693#discussion_r1902242451
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/golem/package.nix b/pkgs/by-name/go/golem/package.nix
> @@ -40,16 +38,10 @@ rustPlatform.buildRustPackage rec {
> [...]
>    ];
>  
> -  buildInputs =
> -    [
> -      fontconfig
> -      (lib.getDev openssl)
> -    ]
> -    ++ lib.optionals stdenv.hostPlatform.isDarwin [

I'm building it right now, I should have the result quite soon.
