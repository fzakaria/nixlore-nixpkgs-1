From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: llvmPackages_git.libc
Date: Sun, 17 Mar 2024 21:14:34 +0000
Message-ID: <296577.c2002619286@nixpkgs.nixlore.dev>
In-Reply-To: <296577@nixpkgs.nixlore.dev>
References: <296577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296577#issuecomment-2002619286
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer that to be added in `pkgs/development/compilers/llvm/common` if possible, since the expression of LLVM 16-18 doesn't really differ much. Recently added subprojects like `libclc` and `mlir` are all implemented in this way.
