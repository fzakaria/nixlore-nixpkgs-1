From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: add toolchains and llvm
Date: Thu, 17 Apr 2025 09:25:42 +0000
Message-ID: <398741.rc2048582922@nixpkgs.nixlore.dev>
In-Reply-To: <398741.patch.7005bac8be02@nixpkgs.nixlore.dev>
References: <398741@nixpkgs.nixlore.dev> <398741.patch.7005bac8be02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398741#discussion_r2048582922
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/toolchains/llvm.chapter.md b/doc/toolchains/llvm.chapter.md
> @@ -0,0 +1,31 @@
> [...]
> +
> +## Using LLVM {#sec-using-llvm}
> +
> +LLVM has two ways of being used. One is by using it across all of nixpkgs and the other is to compile and build other packages.
> +
> +### Building packages with LLVM {#sec-building-packages-with-llvm}
> +
> +Nixpkgs supports two methods of compiling the world with LLVM, one is via setting `useLLVM` in `crossSystem` while importing. This is the recommended way when doing cross compiling as it is more expressive. An example of doing `aarch64-linux` cross from `x86_64-linux` with LLVM on the target is by doing the following:

```suggestion
Nixpkgs supports two methods of compiling the world with LLVM. One is via setting `useLLVM` in `crossSystem` while importing. This is the recommended way when cross compiling as it is more expressive. An example of doing `aarch64-linux` cross compilation from `x86_64-linux` with LLVM on the target is the following:
```
