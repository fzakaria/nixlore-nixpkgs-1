From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: diffutils-3.10 armv6l-linux linux on qemu
Date: Sun, 21 Apr 2024 09:09:29 +0000
Message-ID: <302050.c2067970985@nixpkgs.nixlore.dev>
In-Reply-To: <302050@nixpkgs.nixlore.dev>
References: <302050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302050#issuecomment-2067970985
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That said the rationale for disabling the tests on risc apply to armv6l imo.
> 
> There's an important difference. For RISC-V, we expect that over time fewer people will be building using emulators as hardware gets more powerful, so disabling the tests to accommodate the emulator is a temporary hack. For armv6l, I don't think that's the case, so it wouldn't be something we could get rid of later.

I think the opposite is the case, no? armv6l is getting more and more rare, it's very slow, so compiling a whole distro is a big ask. I expect most building for armv6l to be compiled with qemu.

I would love to report it upstream to qemu but I have no information to give them except that someone said it was a qemu bug. Without an evidence it's difficult to make an issue.
