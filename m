From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: add toolchains and llvm
Date: Tue, 15 Apr 2025 14:07:30 +0000
Message-ID: <398741.rc2044663343@nixpkgs.nixlore.dev>
In-Reply-To: <398741.rc2043790670@nixpkgs.nixlore.dev>
References: <398741@nixpkgs.nixlore.dev> <398741.rc2043790670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398741#discussion_r2044663343
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/toolchains/llvm.chapter.md b/doc/toolchains/llvm.chapter.md
> @@ -0,0 +1,19 @@
> [...]
> +
> +## Using LLVM {#sec-using-llvm}
> +
> +LLVM has two ways of being used. One is by using it across all of nixpkgs and the other is to compile and build other packages.
> +
> +### Building packages with LLVM {#sec-building-packages-with-llvm}
> +
> +To build a package with LLVM, the simplest way is to invoke it with `pkgsLLVM`. The simplest way is to run:

Yes, I think that'd make sense. I can also show how you can setup LLVM cross compiling via `crossPlatform` when importing nixpkgs.
