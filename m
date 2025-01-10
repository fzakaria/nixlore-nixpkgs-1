From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Fri, 10 Jan 2025 14:52:02 +0000
Message-ID: <317026.c2582887629@nixpkgs.nixlore.dev>
In-Reply-To: <317026@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#issuecomment-2582887629
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, you could say I'm one of the maintainers of grub: I use it on both EFI and non-EFI systems and I wrote the NixOS tests.
I'll try to test this when I have some spare time.

As a first impression: can we try to keep it simpler?
This implementation is almost 2000 lines split over 7 files: it looks quite impenetrable to me.
Compared, install-grub.pl is just 800 lines of linear imperative code: I understand it well enough even without knowing perl.
Say, recently I was extending the script to generate [boot loader entries](https://github.com/NixOS/nixpkgs/pull/95901), here I wouldn't even know to where start.
