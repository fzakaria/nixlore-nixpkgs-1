From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libcxx with LLVM+LLD on aarch64-linux
Date: Fri, 11 Apr 2025 17:00:15 +0000
Message-ID: <393603.c2797496038@nixpkgs.nixlore.dev>
In-Reply-To: <393603@nixpkgs.nixlore.dev>
References: <393603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393603#issuecomment-2797496038
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, adding `-DCOMPILER_RT_DISABLE_AARCH64_FMV=TRUE` to `compiler-rt` fixes this problem.
