From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {libllvm,isl,libiberty,libmpc}: fix references to /usr/bin/uname on native FreeBSD
Date: Wed, 20 Nov 2024 07:52:08 +0000
Message-ID: <356763.rc1849767172@nixpkgs.nixlore.dev>
In-Reply-To: <356763.patch.05dc4b5ac8bb@nixpkgs.nixlore.dev>
References: <356763@nixpkgs.nixlore.dev> <356763.patch.05dc4b5ac8bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356763#discussion_r1849767172
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -24,6 +24,8 @@
>  , which
>  , sysctl
>  , buildLlvmTools
> +, buildPackages

Unused argument.
