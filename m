From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixVersions: re-add nix_2_18
Date: Sat, 29 Mar 2025 03:28:52 +0000
Message-ID: <377844.c2763066357@nixpkgs.nixlore.dev>
In-Reply-To: <377844@nixpkgs.nixlore.dev>
References: <377844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377844#issuecomment-2763066357
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * use Lix
> 
> That's the workaround I use, but it has its own bugs too.

If you have found bugs in Lix please do report them! We do fix them especially if they're regressions compared to 2.18. The ideal situation is that Lix can fulfil this goal of being a drop in 2.18 replacement with strictly fewer bugs and no new ones.

Edit: also chiming in that it's annoying to not have 2.18 around to find out if we introduced a regression. but lix 2.90 is a mostly effective substitute for such regression testing.
