From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] sbcl: remove patches, enable checks, allow overriding
Date: Sun, 04 Feb 2024 06:26:48 +0000
Message-ID: <262107.c1925597812@nixpkgs.nixlore.dev>
In-Reply-To: <262107@nixpkgs.nixlore.dev>
References: <262107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262107#issuecomment-1925597812
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OHHHHHHHH MY DAYS of course oh man that is so obvious thank you. Ok I will fix this.

I must admit I did miss it too when looking at the test, so I had to run strace (and I have messed up the patching on the first try…) and then, knowing what exactly is going on, compare with other tests and then still track in the source code how `:search t` is implemented. There are other ways to implement it where the problem wouldn't appear!

> Meanwhile, my machine strays ever further from God's path:

Why am I wondering whether Apple interprets the Aarch64 ISA in a way Qemu's x86_64 emulation code does not expect?…
