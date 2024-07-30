From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: fix compiling with clang
Date: Tue, 30 Jul 2024 01:42:00 +0000
Message-ID: <330252.c2257298687@nixpkgs.nixlore.dev>
In-Reply-To: <330252@nixpkgs.nixlore.dev>
References: <330252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330252#issuecomment-2257298687
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should work now for x86_64-linux, it was working for me because I use aarch64-linux.

> ```
> x265> make[2]: *** No rule to make target 'common/CMakeFiles/common.dir/x86/pixel-a.asm.o', needed by 'libx265.a'.  Stop.     
> x265> make[1]: *** [CMakeFiles/Makefile2:121: CMakeFiles/x265-static.dir/all] Error 2
> ```

I do not understand how this became a problem
