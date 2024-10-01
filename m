From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.bintools: fix copy'n'paste mistake for strip
Date: Tue, 01 Oct 2024 12:49:23 +0000
Message-ID: <345691.c2385694575@nixpkgs.nixlore.dev>
In-Reply-To: <345691@nixpkgs.nixlore.dev>
References: <345691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345691#issuecomment-2385694575
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at the original commit, this was actually on purpose. strip is explicitly mentioned. [3d1e039](https://github.com/NixOS/nixpkgs/commit/3d1e0393328d3c9128b32fbcb00f88e87af25c7c)
> 
> I think the reasoning there actually still makes sense — it's best to mirror the behaviour of LLVM_INSTALL_BINUTILS_SYMLINKS, because that's going to be the easiest way to keep it up to date in future, and there's no point forcing a double symlink resolution, so I think we should keep it as it is.

Fair point. For that it would have been good to leave a comment in the code, to make it obvious that this is intended behavior. But I guess it's not worth the huge rebuild just to add one.
