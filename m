From: "YooLc" <YooLc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgs.pkgsCross.riscv64.gcc14
Date: Tue, 29 Oct 2024 15:51:32 +0000
Message-ID: <351905.c2444681005@nixpkgs.nixlore.dev>
In-Reply-To: <351905@nixpkgs.nixlore.dev>
References: <351905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351905#issuecomment-2444681005
X-GitHub-Login: YooLc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it seems to be known as there is a closed pr targeting the same issue #303514 .

Thank you, I can build `pkgs.pkgsCross.riscv64.gcc14` with the overlay in that PR.

I wonder should we patch `pkgs/development/compilers/gcc/default.nix` and use gcc14 environment to compile RISC-V gcc cross package, because it need `-std=gnu++26` to build.
