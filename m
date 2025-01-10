From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.riscv64.wipe
Date: Fri, 10 Jan 2025 10:30:45 +0000
Message-ID: <371785.c2582318307@nixpkgs.nixlore.dev>
In-Reply-To: <371785@nixpkgs.nixlore.dev>
References: <371785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371785#issuecomment-2582318307
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I tried to patch the `install-sh` file, added "--disable-stripping" to the configureFlags array but without success, installPhase still tries to strip the wipe binary :(
