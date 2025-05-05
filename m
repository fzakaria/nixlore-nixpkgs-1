From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqlite: 3.48.0 -> 3.50.1
Date: Mon, 05 May 2025 18:39:52 +0000
Message-ID: <398702.c2851981780@nixpkgs.nixlore.dev>
In-Reply-To: <398702@nixpkgs.nixlore.dev>
References: <398702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398702#issuecomment-2851981780
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest squashed changes place `tcl` into `nativeBuildInputs` per @marcin-serwin and add the cross-compilation fixes per @trofi 

Unfortunately the aforementioned forum posts do seem to suggest 3.49.1 is very static-compilation unfriendly. I tried (and failed) to backport some of the autoconf/`Makefile.in` changes as patches into 3.49.1 to get `pkgsStatic.sqlite` to go through without success. It seems like that's the main holdup at the moment (I'm open to suggestions or someone picking up the branch to make it work)
