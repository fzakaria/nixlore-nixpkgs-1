From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler-rt: fix android prebuilt toolchain
Date: Tue, 08 Oct 2024 13:20:11 +0000
Message-ID: <347095.c2399831595@nixpkgs.nixlore.dev>
In-Reply-To: <347095@nixpkgs.nixlore.dev>
References: <347095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347095#issuecomment-2399831595
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3\. Are you sure? the fix is for the whole toolchain, not just compiler-rt.

Yes, this PR is mostly targeting compiler-rt so the commit should match that. Also llvm refers to the LLVM derivation which only contains the core libraries and doesn't have things like compiler-rt or clang.
