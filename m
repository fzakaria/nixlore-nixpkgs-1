From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] octave: 9.4.0 -> 10.1.0
Date: Mon, 05 May 2025 09:09:56 +0000
Message-ID: <394495.c2850372171@nixpkgs.nixlore.dev>
In-Reply-To: <394495@nixpkgs.nixlore.dev>
References: <394495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394495#issuecomment-2850372171
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for doing this @doronbehar. I've been swamped this past month and couldn't get to it. There a whole bunch of outstanding auto-updates to some Octave packages that can be looked at too. Some of these minor version bumps may fix the incompatibilities with Octave 10.

I iterated all `octavePackages` and have updated everything I could. The packages that were marked as broken all had a last commit years ago.

> Perhaps we should use a predicate function to mark if an octave package is broken? Something like
> 
> ```nix
> meta.broken = version-greater 10 (packageVersion finalOctave)
> ```

That looks nice, but TBH it looks a bit tricky and I don't have time to try it out in the near future.
