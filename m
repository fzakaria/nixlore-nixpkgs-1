From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vesktop: don't use system vencord by default
Date: Sun, 12 May 2024 16:08:33 +0000
Message-ID: <310696.c2106301642@nixpkgs.nixlore.dev>
In-Reply-To: <310696@nixpkgs.nixlore.dev>
References: <310696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310696#issuecomment-2106301642
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using the updater is just an overall better option, unless we start to update Vencord on a per-commit basis too, which IMO would just cause unnecessary maintenance burden for the maintainers of Vencord (which I am not a part of) due to the sheer volume of commits every day — Nightly Vencord, in all honesty, is just a bit too much to bear.

this is also not mentioning the delay between these updates going from master -> nix{pkgs,os}-unstable -> nixos-23.11/24.05. during this, the issue mentioned above will persist until the user manually overrides this option

being a bit more imperative isn't great, but it's a much better alternative to the primary function of this package breaking fairly regularly. the option (and our patch, as keep in mind this is *not* a feature intended by or supported by upstream) also remains for those who wish to not go this route
