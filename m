From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox: 4.46.3 -> 4.47.2
Date: Sun, 13 Apr 2025 17:40:37 +0000
Message-ID: <389926.rc2041173286@nixpkgs.nixlore.dev>
In-Reply-To: <389926.patch.0bbeedc62cb8@nixpkgs.nixlore.dev>
References: <389926@nixpkgs.nixlore.dev> <389926.patch.0bbeedc62cb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389926#discussion_r2041173286
X-GitHub-Login: kilyanni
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

With `qt6` added, can `libsForQt5` be dropped?
