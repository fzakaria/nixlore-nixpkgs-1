From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustc for powerpc64 ELFv2 ABI
Date: Sat, 05 Jul 2025 20:18:33 +0000
Message-ID: <416907.c3039853147@nixpkgs.nixlore.dev>
In-Reply-To: <416907@nixpkgs.nixlore.dev>
References: <416907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416907#issuecomment-3039853147
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of curiosity, do you *require* glibc ELFv2 on powerpc64 for anything, or would ELFv1 work for you as well and this is more of a "this platform example isn't functional enough"-kinda issue? I'm currently working on bootstrapping glibc ELFv1 on hardware, after previously abandoning a similar effort using glibc ELFv2 due to various issues with tools only expecting, or being precompiled for, the former. Would be curious about your input.

> - This comment mentions a distro which automatically patches rustc to compile for ABI v2

Do you happen to know which patch allows for that? Judging by their profile, it might be a patch from Chimera Linux, but the closest thing I can find there is a patch to add a custom target for their platforms to `rustc`, and those all use *musl* instead of glibc.
