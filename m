From: "48cf" <48cf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: limine
Date: Wed, 17 Apr 2024 08:43:28 +0000
Message-ID: <304746.c2060724418@nixpkgs.nixlore.dev>
In-Reply-To: <304746@nixpkgs.nixlore.dev>
References: <304746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304746#issuecomment-2060724418
X-GitHub-Login: 48cf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce the failure by running `nix-build https://github.com/NixOS/nixpkgs/archive/master.tar.gz --attr limine` on my x86-64 Linux virtual machine and I currently don't have an aarch64/risc-v Linux virtual machine set up to test it on. Perhaps it is related to you trying to build it on macOS? I can't test that very easily as I don't use Nix on macOS, but I will try building Limine manually. Could you also post the full output of `nix-store -l /nix/store/gf6cml15s4qqvm2j59pimda9ir727jgm-limine-7.3.1.drv` as suggested by the log?

edit: I have no issues building Limine from a release tarball manually on my M1 MBA running macOS 14.0, llvm 17.0.6, nasm 2.16.02, GNU mtools 4.0.43 and GNU make 4.4.1
