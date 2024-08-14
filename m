From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] browsr: 1.19.0 -> 1.21.0, mupdf: 1.23.6 -> 1.24.8, python312Packages.pymupdf: 1.23.6 -> 1.24.8, python312Packages.textual-universal-directory: 1.1.0 -> 1.5.0
Date: Wed, 14 Aug 2024 18:21:05 +0000
Message-ID: <332385.c2289534058@nixpkgs.nixlore.dev>
In-Reply-To: <332385@nixpkgs.nixlore.dev>
References: <332385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332385#issuecomment-2289534058
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I went and merged this since while those changes are nice to have, they're not essential, and `mupdf` is broken for a long time in `nixpkgs` so it is better to fix it and improve the package later.
> 
> Then why were the other PRs closed??

Because the main thing that is the bump is done, the only changes are smaller ones that can be done targeting either master or staging.

I think at that point it will be better to just remake the PR since there are lots of conflicts.
