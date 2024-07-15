From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aflplusplus: 4.10c -> 4.20c
Date: Mon, 15 Jul 2024 19:06:29 +0000
Message-ID: <305773.rc1678274797@nixpkgs.nixlore.dev>
In-Reply-To: <305773.rc1677203569@nixpkgs.nixlore.dev>
References: <305773@nixpkgs.nixlore.dev> <305773.rc1677203569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305773#discussion_r1678274797
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/aflplusplus/qemu.nix b/pkgs/tools/security/aflplusplus/qemu.nix
> @@ -24,8 +24,8 @@ stdenv.mkDerivation {
>    src = fetchFromGitHub {
>      owner = "AFLplusplus";
>      repo = "qemuafl";
> -    rev = "a1321713c7502c152dd7527555e0f8a800d55225";
> -    sha256 = "sha256-HLlOHqT2vrHjHyu4n83IzVzKv9ErinephLLev1E10nM=";
> +    rev = "40033af00c4c5de172ed4fe60c21b9edbd2c189d";

This commit https://github.com/AFLplusplus/AFLplusplus/commit/07bc202e0ad940e0cc7c8770f69ceb32ed851384 sets it to `40033af00c`
