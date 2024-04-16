From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c3c: add version check
Date: Tue, 16 Apr 2024 15:55:52 +0000
Message-ID: <304409.rc1567606360@nixpkgs.nixlore.dev>
In-Reply-To: <304409.rc1566680073@nixpkgs.nixlore.dev>
References: <304409@nixpkgs.nixlore.dev> <304409.rc1566680073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304409#discussion_r1567606360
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

I see. I followed [the pattern that I saw the most](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+testVersion+language%3ANix+path%3Apkgs%2F&type=code), but maybe this is better?
