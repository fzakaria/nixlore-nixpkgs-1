From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c3c: add version check
Date: Mon, 22 Apr 2024 04:42:21 +0000
Message-ID: <304409.rc1574116597@nixpkgs.nixlore.dev>
In-Reply-To: <304409.rc1566680073@nixpkgs.nixlore.dev>
References: <304409@nixpkgs.nixlore.dev> <304409.rc1566680073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304409#discussion_r1574116597
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/c3c/default.nix b/pkgs/development/compilers/c3c/default.nix
> @@ -3,6 +3,8 @@
>  , fetchFromGitHub
>  , cmake
>  , python3
> +, testers
> +, c3c
>  }:
>  
>  llvmPackages.stdenv.mkDerivation rec {

I see; I'm going to chose to leave it, thank you for the comment :)
