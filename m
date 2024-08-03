From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: fix building with llvm
Date: Sat, 03 Aug 2024 01:14:28 +0000
Message-ID: <329995.c2266314052@nixpkgs.nixlore.dev>
In-Reply-To: <329995@nixpkgs.nixlore.dev>
References: <329995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329995#issuecomment-2266314052
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally that would not be another compiler-rt but just be the santizers, linking compiler-rt/libc/etc. as needed,

How exactly would that look like? Would we have a `$sanitized` output which has `lib` with several libs that are just the sanitizer built versions of what's in the main output?
