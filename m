From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.tcl
Date: Thu, 11 Apr 2024 02:54:02 +0000
Message-ID: <303259.c2048844429@nixpkgs.nixlore.dev>
In-Reply-To: <303259@nixpkgs.nixlore.dev>
References: <303259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303259#issuecomment-2048844429
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in both cases, it seems the SHLIB_LD variable is getting set to a string that contains `-shared`, even when `--enable-shared=no` is passed to the makefile.
