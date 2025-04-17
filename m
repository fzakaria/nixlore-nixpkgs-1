From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: add toolchains and llvm
Date: Thu, 17 Apr 2025 09:25:02 +0000
Message-ID: <398741.rc2048581798@nixpkgs.nixlore.dev>
In-Reply-To: <398741.rc2046242975@nixpkgs.nixlore.dev>
References: <398741@nixpkgs.nixlore.dev> <398741.rc2046242975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398741#discussion_r2048581798
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/toolchains/llvm.chapter.md b/doc/toolchains/llvm.chapter.md
> @@ -0,0 +1,32 @@
> +# The LLVM Toolchain {#chap-toolchains}
> +
> +LLVM is a target-independent optimizer and code generator and serves as the basis for many compilers such as Haskell's GHC, Rust, Zig, and many others. It forms the base tools for Apple's Darwin platform.

Got it. Should still say rustc instead of Rust.
