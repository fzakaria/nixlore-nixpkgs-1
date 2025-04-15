From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: add toolchains and llvm
Date: Tue, 15 Apr 2025 06:59:10 +0000
Message-ID: <398741.rc2043788884@nixpkgs.nixlore.dev>
In-Reply-To: <398741.patch.7005bac8be02@nixpkgs.nixlore.dev>
References: <398741@nixpkgs.nixlore.dev> <398741.patch.7005bac8be02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398741#discussion_r2043788884
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/toolchains/llvm.chapter.md b/doc/toolchains/llvm.chapter.md
> @@ -0,0 +1,19 @@
> +# The LLVM Toolchain {#chap-toolchains}
> +
> +LLVM is a target-independent optimizer and code generator and serves as the basis for many languages such as Haskell, Rust, Zig, and many other languages. It forms the base tools for Apple's Darwin platform.

I think it would be more accurate to talk about compilers than languages.
