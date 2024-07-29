From: "vringar" <vringar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: fix update-deps.sh to use Nix bash
Date: Mon, 29 Jul 2024 17:46:07 +0000
Message-ID: <329272.rc1695633955@nixpkgs.nixlore.dev>
In-Reply-To: <329272.rc1694966822@nixpkgs.nixlore.dev>
References: <329272@nixpkgs.nixlore.dev> <329272.rc1694966822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329272#discussion_r1695633955
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/gnudisassembler/default.nix b/pkgs/tools/security/ghidra/extensions/gnudisassembler/default.nix
> @@ -48,6 +48,7 @@ buildGhidraExtension {
>    buildInputs = [
>      zlib
>    ];
> +  gradleBuildTask = "build";

Done :)
