From: "biodranik" <biodranik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Sun, 20 Apr 2025 19:35:50 +0000
Message-ID: <394444.c2817309097@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#issuecomment-2817309097
X-GitHub-Login: biodranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One [check shows](https://logs.ofborg.org/?key=nixos/nixpkgs.394444&attempt_id=b13eae03-7612-4e00-99e5-31cadc84e0e3) "neutral" and failed due to a timeout for llvm compilation on darwin x86_64. What is usually done in such cases?
```
[2068/3749] Building CXX object lib/Target/Mips/MCTargetDesc/CMakeFiles/LLVMMipsDesc.dir/MipsMCCodeEmitter.cpp.o
error: building of '/nix/store/2a1lyv8bnp5x64sra8iwrvqmnlr0z97p-llvm-19.1.7.drv^dev' from .drv file timed out after 3600 seconds
```
