From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: condition doFakeLibgcc on !stdenv.hostPlatform.isStatic
Date: Fri, 18 Jul 2025 19:53:30 +0000
Message-ID: <417354.c3090565221@nixpkgs.nixlore.dev>
In-Reply-To: <417354@nixpkgs.nixlore.dev>
References: <417354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417354#issuecomment-3090565221
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsCross.musl64.pkgsStatic.pkgsLLVM.libunwind` is not LLVM's libunwind.
