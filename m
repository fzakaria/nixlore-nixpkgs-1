From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.llvmPackages_19.compiler-rt
Date: Mon, 05 Aug 2024 22:55:39 +0000
Message-ID: <329838.c2270055813@nixpkgs.nixlore.dev>
In-Reply-To: <329838@nixpkgs.nixlore.dev>
References: <329838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329838#issuecomment-2270055813
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Really? It seems to be the [right version name](https://github.com/NixOS/nixpkgs/commit/3827d51c23b9799323c180bc0d528b80ef365ad9).

Yeah, that's two weeks ago. Git is updated every week on Sunday. The PR for this week's update worked (although it only tests LLVM to clang).

> Following the [advice in the PR that introduced this issue](https://github.com/llvm/llvm-project/pull/92456#issuecomment-2118873554), I tried adding `"-DCOMPILER_RT_BUILD_CTX_PROFILE=OFF"` to `cmakeFlags`, and it works

Interesting, I can get on this tonight.
