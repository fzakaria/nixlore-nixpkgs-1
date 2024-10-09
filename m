From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests/srcOnly: init
Date: Wed, 09 Oct 2024 21:18:32 +0000
Message-ID: <347548.rc1794241652@nixpkgs.nixlore.dev>
In-Reply-To: <347548@nixpkgs.nixlore.dev>
References: <347548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347548#discussion_r1794241652
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -927,6 +927,7 @@ in {
>    spacecookie = handleTest ./spacecookie.nix {};
>    spark = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./spark {};
>    sqlite3-to-mysql = handleTest ./sqlite3-to-mysql.nix {};
> +  srcOnly = pkgs.callPackage ./srcOnly.nix {};

Not a nixos/vm test, put it in `pkgs/test/default.nix` and `pkgs/build-support/src-only/test.nix` instead.
