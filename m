From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python31{1,2}Packages.{comicon,mandown}: unbreak -- relax deps
Date: Wed, 08 May 2024 21:24:41 +0000
Message-ID: <310176.c2101506311@nixpkgs.nixlore.dev>
In-Reply-To: <310176@nixpkgs.nixlore.dev>
References: <310176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310176#issuecomment-2101506311
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This builds fine, but it produces a runtime import error:
> 
> Does this also happen when running `/nix/store/9xra83rr46ff3n5n78623kswfyc89qlp-python3.11-mandown-1.7.0/bin/mandown-gui` outside the nixpkgs-review session?

It does not! I assume nixpkgs-review modifies `PYTHONPATH`?

Good to know though :D
