From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aflplusplus: 4.10c -> 4.20c
Date: Mon, 15 Jul 2024 21:00:18 +0000
Message-ID: <305773.rc1678388167@nixpkgs.nixlore.dev>
In-Reply-To: <305773.rc1677203569@nixpkgs.nixlore.dev>
References: <305773@nixpkgs.nixlore.dev> <305773.rc1677203569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305773#discussion_r1678388167
X-GitHub-Login: doronbehar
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

> I think this is this: [AFLplusplus/AFLplusplus@`stable`/qemu_mode/QEMUAFL_VERSION (commits)](https://github.com/AFLplusplus/AFLplusplus/commits/stable/qemu_mode/QEMUAFL_VERSION)

@Sigmanificient this is a great link to put in a comment near that revision. Could you please do that? Besides that this PR can be merged IMO.
