From: "jayay" <jayay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Linux kernel on riscv64
Date: Sat, 23 Nov 2024 07:00:35 +0000
Message-ID: <351811.c2495374210@nixpkgs.nixlore.dev>
In-Reply-To: <351811@nixpkgs.nixlore.dev>
References: <351811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351811#issuecomment-2495374210
X-GitHub-Login: jayay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@skeuchel I've been trying to rebuild my system a bunch of times now and these bugs were not reproducible but appeared all over the place (but in different files or packages).

I stumbled upon [this thread on the Debian mailing list](https://lists.debian.org/debian-riscv/2024/10/msg00007.html) discussing a FS corruption bug which my setup appears to be affected by. I decided to abandon my current NixOS install and rebuild it with kernel 6.12, where the bug might be fixed.

Closing this, since it's not a NixOS problem
