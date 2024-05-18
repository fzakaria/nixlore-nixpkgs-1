From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: fix build for native FreeBSD
Date: Sat, 18 May 2024 01:31:06 +0000
Message-ID: <311779.c2118549609@nixpkgs.nixlore.dev>
In-Reply-To: <311779@nixpkgs.nixlore.dev>
References: <311779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311779#issuecomment-2118549609
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think meson may not actually use ldd, and that was just a diff I forgot to remove at some point. I've built everything in stdenv that I think relies on meson, and most of the stuff out of stdenv that uses meson is desktop stuff, which does work on the freebsd-staging branch but I'll have to test that later. The diff is looking spiffy!
