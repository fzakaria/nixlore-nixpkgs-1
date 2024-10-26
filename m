From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nim-2-0
Date: Sat, 26 Oct 2024 04:34:07 +0000
Message-ID: <350913.c2439329401@nixpkgs.nixlore.dev>
In-Reply-To: <350913@nixpkgs.nixlore.dev>
References: <350913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350913#issuecomment-2439329401
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I mean first of all the high cpu usage is not nix problem it's either nim_lsp or nim itself problem and two packages broken? Can you please send a hydra log of a package that is broken so I can deep dive into the issue

> Nim-2.0.4 is still the default Nim-2 on the release-24.05 branch so we should sort this out before 24.11 (#344920). I would prefer just to fix everything that we have packaged so that it runs with 2.2.0.

And second of all this might be a blocker, but I can't confirm until you provide hydra logs. And confirm it's a nix problem (not a nim problem)
