From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cygwin: add as a cross-compilation target, and get bash.exe to compile
Date: Thu, 07 Nov 2024 04:32:07 +0000
Message-ID: <354137.rc1832039482@nixpkgs.nixlore.dev>
In-Reply-To: <354137.patch.8c9c583f7c86@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev> <354137.patch.8c9c583f7c86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137#discussion_r1832039482
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -325,6 +325,11 @@ rec {
>      libc = "ucrt"; # This distinguishes the mingw (non posix) toolchain
>    };
>  
> +  cygwin = {

Probably should call this `x86_64-cygwin`.
