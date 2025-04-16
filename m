From: "tensor5" <tensor5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox: 4.46.3 -> 4.47.2
Date: Wed, 16 Apr 2025 07:56:08 +0000
Message-ID: <389926.rc2046328274@nixpkgs.nixlore.dev>
In-Reply-To: <389926.rc2041173286@nixpkgs.nixlore.dev>
References: <389926@nixpkgs.nixlore.dev> <389926.rc2041173286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389926#discussion_r2046328274
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitbox/package.nix b/pkgs/by-name/bi/bitbox/package.nix
> @@ -2,28 +2,32 @@
>    lib,
>    stdenv,
>    fetchFromGitHub,
> +  runCommand,
>    buildNpmPackage,
>    clang,
>    go,
>    libsForQt5,

Same as below, `rcc` is not present in Qt6.
