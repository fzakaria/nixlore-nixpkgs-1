From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxManualConfig: keep *.dtsi in dev output
Date: Thu, 13 Feb 2025 09:18:28 +0000
Message-ID: <379794.c2655984646@nixpkgs.nixlore.dev>
In-Reply-To: <379794@nixpkgs.nixlore.dev>
References: <379794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379794#issuecomment-2655984646
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Two reason for not using kernel.src.
> 
>     1. src may be either tarball or directory, if src is a tarball then ${kernel.src}/arch/$linuxArch/boot/dts is not a directory.
> 
>     2. kernel src are often patched, if patches including modifying *.dtsi files, then  ${kernel.src} is not the correct source.

`lib.srcOnly` exists to get you the unpacked, patched sources.
