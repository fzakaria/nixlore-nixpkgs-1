From: "rhodes-b" <rhodes-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghostty | error while loading shared libraries: libappstream.so.5
Date: Sat, 28 Dec 2024 20:11:17 +0000
Message-ID: <368742.c2564426618@nixpkgs.nixlore.dev>
In-Reply-To: <368742@nixpkgs.nixlore.dev>
References: <368742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368742#issuecomment-2564426618
X-GitHub-Login: rhodes-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is expected its an upstream issue with Zig detecting page sizes [ziglang/zig#20511](https://github.com/ziglang/zig/pull/20511)
> > 
> > unfortunately right now you have to patch zig yourself https://github.com/ziglang/zig/blob/8c232922bdf21d9936db94447da21ac0dd9ec319/lib/std/mem.zig#L17 by changing this line to `16 * 1024` (16k page size vs 4k which is normal for x86-64)
> 
> Does Ubuntu 24.04 on x86-64 really use 16K page sizes? I thought that that problem only applied to Linux running on Apple silicon?

I had the wrong thrad open somehow I meant to reply here
https://github.com/ghostty-org/ghostty/discussions/2860
Tbh idk how I even had this open
