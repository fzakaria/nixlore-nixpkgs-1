From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.openai-whisper: fix Darwin build
Date: Tue, 14 May 2024 17:16:26 +0000
Message-ID: <311503.rc1600393547@nixpkgs.nixlore.dev>
In-Reply-To: <311503.rc1600384803@nixpkgs.nixlore.dev>
References: <311503@nixpkgs.nixlore.dev> <311503.rc1600384803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311503#discussion_r1600393547
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -189,7 +189,7 @@ buildPythonPackage rec {
>    meta = with lib; {
>      description = "Language and compiler for writing highly efficient custom Deep-Learning primitives";
>      homepage = "https://github.com/openai/triton";
> -    platforms = lib.platforms.unix;
> +    platforms = platforms.linux;

Done.
