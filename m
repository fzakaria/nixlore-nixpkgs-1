From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: drop `darwinMinVersionHook` for macOS < 11
Date: Fri, 03 Jan 2025 18:46:23 +0000
Message-ID: <370693.rc1902068303@nixpkgs.nixlore.dev>
In-Reply-To: <370693.rc1902067960@nixpkgs.nixlore.dev>
References: <370693@nixpkgs.nixlore.dev> <370693.rc1902067960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370693#discussion_r1902068303
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conduwuit/package.nix b/pkgs/by-name/co/conduwuit/package.nix
> @@ -55,12 +53,7 @@ rustPlatform.buildRustPackage rec {
>        zstd
>      ]
>      ++ lib.optional enableJemalloc rust-jemalloc-sys'
> -    ++ lib.optional enableLiburing liburing
> -    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -      apple-sdk_15

Sorry, just read the last part of your description... lmao
