From: "MarioAndWeegee3" <MarioAndWeegee3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: llvm-mos-sdk
Date: Wed, 28 Feb 2024 20:42:44 +0000
Message-ID: <292153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292153
X-GitHub-Login: MarioAndWeegee3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

From [their wiki](https://llvm-mos.org/wiki/Welcome):

>  llvm-mos is a fork of [LLVM](https://llvm.org/) supporting the [MOS Technology](https://en.wikipedia.org/wiki/MOS_Technology) 65xx series of microprocessors and their clones.
> 
>  Compiler Explorer currently supports the llvm-mos toolchain, so you can experiment with the compiler without downloading anything. Here's a [simple Commodore 64 project](https://godbolt.org/z/WGa169Kve) that shows the compiler in action.
> 
> To download and use the tools locally, check out [Getting started](https://github.com/llvm-mos/llvm-mos-sdk#getting-started).
> 
> Our work encompasses the following:
> 
> - An open-source [fork of LLVM](https://github.com/llvm-mos/llvm-mos) that provides first-class support to the [MOS 6502](https://en.wikipedia.org/wiki/MOS_Technology_6502) and near compatibles.  Our compiler implements [multiple novel approaches](https://www.youtube.com/watch?v=2lW3WHPtmKo) in order to optimize 6502 code size and speed, and it tends to outperform legacy 6502 compilers.  Our compiler includes, but is not limited to:
>   - broad C99 and C++11 freestanding compatibility
>   - built-in [IEEE-754 floating point support](https://github.com/llvm-mos/llvm-mos/issues/10)
>   - first-class [integrated 65xx assembler support](https://llvm-mos.org/wiki/Assembler)
>   - clang's world-class error messages
> - An open-source [software development kit](https://github.com/llvm-mos/llvm-mos-sdk) (SDK) that comprises target-specific code for common 65xx-based microcomputers.  It includes a [minimal C standard library](https://github.com/llvm-mos/llvm-mos-sdk/tree/main/mos-platform/common) with support for memory management and text output.  Some [example programs](https://github.com/llvm-mos/llvm-mos-sdk/tree/main/examples) are included.  We currently support [over two dozen targets](https://github.com/llvm-mos/llvm-mos-sdk/tree/main/mos-platform), including a [host-based simulator](https://github.com/llvm-mos/llvm-mos-sdk/tree/main/utils/sim).  The list of supported targets is growing rapidly.
> - [Complete ELF support](https://llvm-mos.org/wiki/ELF_specification) for the 6502 series, which permits us to use the existing [suite of LLVM tools](https://github.com/llvm-mos/llvm-mos/blob/main/clang/cmake/caches/MOS.cmake#L36) for creating, analyzing and modifying 6502 object files and libraries.
> - An open-source automated [test](https://github.com/llvm-mos/llvm-test-suite) and [packaging](https://github.com/llvm-mos/llvm-mos-sdk/blob/main/.github/workflows/package.yml) infrastructure.  We use [Github runners](https://docs.github.com/en/actions/using-github-hosted-runners/about-github-hosted-runners) to verify builds of our compiler against appropriate LLVM test suites, as well as our own [smoke tests](https://github.com/llvm-mos/smoke-test).  We also run [automated benchmarks](https://llvm-mos.github.io/llvm-test-suite) using this infrastructure.
> 
> Ongoing public development discussions occur on Discord. If you'd like to help, then [please join our Discord group now](https://discord.gg/D9gRm3aznh).
> **Notice**
> The llvm-mos project is not officially affiliated with or endorsed by the LLVM Foundation. Our project is a fork of LLVM that provides a new backend and Clang target; our project is based on LLVM, not a part of LLVM. Our use of LLVM or other related trademarks does not imply affiliation or endorsement.

**Metadata**

* homepage URL: https://www.llvm-mos.org/
* source URL: https://github.com/llvm-mos/llvm-mos-sdk
* license: Apache v2 with LLVM Exceptions
* platforms: linux, macos, windows

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292153
