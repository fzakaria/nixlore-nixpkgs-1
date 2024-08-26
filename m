From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyton312Packages.arelle: 18.3 -> 2.30.25, unbreak, refactor
Date: Mon, 26 Aug 2024 12:21:43 +0000
Message-ID: <337284.c2310077319@nixpkgs.nixlore.dev>
In-Reply-To: <337284@nixpkgs.nixlore.dev>
References: <337284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337284#issuecomment-2310077319
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been ages since I've used this, so I haven't been a great maintainer for it. I hope you've fixed this because you need it, not because it was on a list of failed packages.

> I had to remove `arelle-headless` package variant, since this newer version doesn't allow separating the gui and non-gui functionality cleanly.

It wasn't very clean in the first place, so this is not a big loss.
