From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] code-cursor: 0.49.6 -> 0.50.5
Date: Tue, 20 May 2025 05:01:41 +0000
Message-ID: <408257.c2892967739@nixpkgs.nixlore.dev>
In-Reply-To: <408257@nixpkgs.nixlore.dev>
References: <408257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408257#issuecomment-2892967739
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wow, you weren't kidding when you said cursor has a quick release window/cycle.

It's one of the things that drove me nuts. They used to drop updates far too quickly and they'd usually be broken, needing another immediate update. That model doesn't work well with nix where people expect stability. 

The cursor team has become much more disciplined. They started differentiating between stable and prerelease ("latest" in the api). On the other hand, people will demand that you give them the prereleases; it's a bad idea and I hope you two can resist the temptation. Remain on stable, even if prerelease dangles tantalizing treats before your eyes, and life will be much easier. 

P.S. The reason I left as a maintainer is I was tired of being bombarded by requests (usually for the latest unstable, or to support some weird configuration) by people who weren't willing to do the work. Have good boundaries and hold to them.
