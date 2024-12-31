From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib3mf: 2.2.0 -> 2.3.2; openscad: unpin cgal_4; fix darwin
Date: Tue, 31 Dec 2024 09:33:03 +0000
Message-ID: <369588.c2566284220@nixpkgs.nixlore.dev>
In-Reply-To: <369588@nixpkgs.nixlore.dev>
References: <369588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369588#issuecomment-2566284220
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Got it. Why doesn't `openscad` build with my previous nix configuration anymore (`sandbox = false`)?
> 
> hard to say given the unknowns of your system. speculating:
> 
> * maybe it would never build and you were just pulling the cached build built on hydra?
> * the impurities on your system are not compatible with the recent major updates (clang-19, boost-186, etc) but were fine with the old build tools (clang-16) and packages?
> * ???

Yeah, that makes sense. The first option seems likely.

I use `nix-darwin`, where `sandbox = false` is the default behavior. Just wanted to understand the reasons if I'm to change my nix config.
