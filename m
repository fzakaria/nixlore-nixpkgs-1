From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add zstd compression support for llvm 15 and above
Date: Thu, 14 Dec 2023 14:01:37 +0000
Message-ID: <274166.rc1426759200@nixpkgs.nixlore.dev>
In-Reply-To: <274166.patch.43a3600af20f@nixpkgs.nixlore.dev>
References: <274166@nixpkgs.nixlore.dev> <274166.patch.43a3600af20f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274166#discussion_r1426759200
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/git/llvm/default.nix b/pkgs/development/compilers/llvm/git/llvm/default.nix
> @@ -17,6 +17,7 @@
>  , version
>  , release_version
>  , zlib
> +, enableZstd ? true zstd

This is not valid syntax.

But do we even need an option?  Is there any indication anybody would want to disable it?
