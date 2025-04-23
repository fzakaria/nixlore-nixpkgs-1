From: "biodranik" <biodranik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Wed, 23 Apr 2025 12:47:54 +0000
Message-ID: <394444.c2824188488@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#issuecomment-2824188488
X-GitHub-Login: biodranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again [the same failure](https://logs.ofborg.org/?key=nixos/nixpkgs.394444&attempt_id=0c90460c-93e9-4449-b330-bf9a2f335fbe) of the long llvm build due to low timeout:
```
[2018/3749] Building CXX object lib/Target/ARM/MCTargetDesc/CMakeFiles/LLVMARMDesc.dir/ARMMCExpr.cpp.o
error: building of '/nix/store/f0fqf0zlj4x3r38w8gw83x2fl8y1j15n-llvm-19.1.7.drv^dev' from .drv file timed out after 3600 seconds
```
