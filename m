From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib3mf: 2.2.0 -> 2.3.2; openscad: unpin cgal_4; fix darwin
Date: Tue, 31 Dec 2024 08:52:38 +0000
Message-ID: <369588.c2566253693@nixpkgs.nixlore.dev>
In-Reply-To: <369588@nixpkgs.nixlore.dev>
References: <369588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369588#issuecomment-2566253693
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is with `sandbox = relaxed`. I was expecting the build to keep working with my existing nix config.
> 
> Build log

the 4 failure are due to https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.kicad.aarch64-darwin failing and it appears it never built on darwin.
