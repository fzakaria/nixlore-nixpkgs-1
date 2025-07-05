From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustc for powerpc64 ELFv2 ABI
Date: Sat, 05 Jul 2025 21:03:13 +0000
Message-ID: <416907.c3040189633@nixpkgs.nixlore.dev>
In-Reply-To: <416907@nixpkgs.nixlore.dev>
References: <416907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416907#issuecomment-3040189633
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Out of curiosity, do you require glibc ELFv2 on powerpc64 for anything, or would ELFv1 work for you as well and this is more of a "this platform example isn't functional enough"-kinda issue?

It is rather the latter. I ran into some issues, like for example [`kexec-tools` hardcoding ELFv2 for PowerPC no-matter-what](https://github.com/NixOS/nixpkgs/blob/d3b248481cb9d62ca3fe783d641012c861e18205/pkgs/by-name/ke/kexec-tools/package.nix#L27-L30), which led me to believe ELFv2 would actually work better out-of-the-box.

> Do you happen to know which patch allows for that?

No, but I would be very interested to know!
