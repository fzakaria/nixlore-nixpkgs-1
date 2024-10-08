From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler-rt: fix android prebuilt toolchain
Date: Tue, 08 Oct 2024 00:59:05 +0000
Message-ID: <347095.r2353175354@nixpkgs.nixlore.dev>
In-Reply-To: <347095@nixpkgs.nixlore.dev>
References: <347095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347095#pullrequestreview-2353175354
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

1. Could you please elaborate what sort of error this fixes? Also explain how we can reproduce the error. If there's a specific issue this fixes, please link the issue here.
2. Both commits can be 1, we've already formatted LLVM so we don't need additional format commits. Also, please follow the contribution guidelines when naming commits.
3. This PR & its commit should be renamed to something like `llvmPackages.compiler-rt: fix android prebuilt toolchain`.
