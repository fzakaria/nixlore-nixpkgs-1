From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta: wrap maintainers attribute to include team members
Date: Thu, 01 May 2025 18:35:02 +0000
Message-ID: <402991.c2845447847@nixpkgs.nixlore.dev>
In-Reply-To: <402991@nixpkgs.nixlore.dev>
References: <402991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402991#issuecomment-2845447847
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead of merging this one, @SigmaSquadron perhaps we can open a PR doing what has been suggested and discussed above?

I'm all for it! Unfortunately, I'm not entirely sure how to do that. My first instinct was adding [these](https://github.com/SigmaSquadron/nixpkgs/blob/fc425f143c86fb2aba9567ae62c91a1bc1b858ea/pkgs/stdenv/generic/check-meta.nix#L597-L601) lines to `check-meta.nix`.

Edit: I was on the right track, I think! Just needed to use `concatMap` instead of `map`.
