From: "sblgroq" <sblgroq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc-arm-embedded-13: Python in gdb is broken, `import subprocess` fails
Date: Thu, 30 Jan 2025 17:26:54 +0000
Message-ID: <303651.c2625123851@nixpkgs.nixlore.dev>
In-Reply-To: <303651@nixpkgs.nixlore.dev>
References: <303651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303651#issuecomment-2625123851
X-GitHub-Login: sblgroq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A comment on another issue ([#299754 (comment)](https://github.com/NixOS/nixpkgs/issues/299754#issuecomment-2025419464)) suggests this workaround:
> 
> > As a workaround, you can use `pkgsCross.arm-embedded.buildPackages.gdb` instead of `gcc-arm-embedded`

This fixed it for me...
