From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel: Support for Snapdragon X Elite based devices
Date: Fri, 18 Apr 2025 10:31:37 +0000
Message-ID: <399704.c2815204240@nixpkgs.nixlore.dev>
In-Reply-To: <399704@nixpkgs.nixlore.dev>
References: <399704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399704#issuecomment-2815204240
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Aleksanaa , will give it a try. 

> It actually has a standard UEFI, which is really great.

Unfortunately, there's not a simple way to specify the dtb.

https://github.com/NixOS/nixpkgs/pull/396334

That's great and the bootloader works. Issue is that the ISO is not 

However, I managed to get working system. Required some additional options to be setup for the ISO.

https://github.com/NixOS/nixos-hardware/pull/1444

So the reason is to streamline this for everyone in a maintainable way.
