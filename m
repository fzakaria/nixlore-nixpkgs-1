From: "nicccotine" <nicccotine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ladybird: Fails to launch on x86_64-linux
Date: Mon, 03 Mar 2025 09:48:14 +0000
Message-ID: <386413.c2693807380@nixpkgs.nixlore.dev>
In-Reply-To: <386413@nixpkgs.nixlore.dev>
References: <386413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386413#issuecomment-2693807380
X-GitHub-Login: nicccotine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Setting programs.ladybird.enable to true fixed this for me
> 
> Oh no... [#350266 (comment)](https://github.com/NixOS/nixpkgs/issues/350266#issuecomment-2428787124)
> 
> I will try enabling the fontDir module once I get access to a NixOS machine tonight.

Setting fonts.fontDir.enable to true and setting programs.ladybird.enable to false again allowed me to run ladybird without any issues as well.
