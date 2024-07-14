From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aflplusplus: 4.10c -> 4.20c
Date: Sun, 14 Jul 2024 20:53:06 +0000
Message-ID: <305773.rc1677203569@nixpkgs.nixlore.dev>
In-Reply-To: <305773.patch.0d66f562a733@nixpkgs.nixlore.dev>
References: <305773@nixpkgs.nixlore.dev> <305773.patch.0d66f562a733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305773#discussion_r1677203569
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

In the next update of AFLplusplus, how would we be able to know what revision to use? Is this a submodule or something alike?
