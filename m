From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib3mf: 2.2.0 -> 2.3.2; openscad: unpin cgal_4; fix darwin
Date: Tue, 31 Dec 2024 09:02:05 +0000
Message-ID: <369588.c2566261293@nixpkgs.nixlore.dev>
In-Reply-To: <369588@nixpkgs.nixlore.dev>
References: <369588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369588#issuecomment-2566261293
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is with `sandbox = relaxed`. I was expecting the build to keep working with my existing nix config.
> > Build log
> 
> the 4 failure are due to [hydra.nixos.org/job/nixpkgs/trunk/python312Packages.kicad.aarch64-darwin](https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.kicad.aarch64-darwin) failing and it appears it never built on darwin.

Got it. Why doesn't `openscad` build with my previous nix configuration anymore (`sandbox = false`)?
