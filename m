From: "julius-boettger" <julius-boettger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitnuro: add libGL
Date: Thu, 30 May 2024 16:08:39 +0000
Message-ID: <278514.c2140093673@nixpkgs.nixlore.dev>
In-Reply-To: <278514@nixpkgs.nixlore.dev>
References: <278514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278514#issuecomment-2140093673
X-GitHub-Login: julius-boettger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking good!

I tried adding `aarch64` support on a copy of this package in my configuration. [See this commit](https://github.com/julius-boettger/dotfiles/commit/876aaea3709f17dbe68b8894f9a4124fd67bf9cf). I don't know if this is the proper way to do what we want to do here, but it should work. At least it does for `x86_64`. I admittedly could not test it on an `aarch64` device, as I don't own one (yet).

If these circumstances are acceptable, I would appreciate it if something similar could already be part of this PR, as I plan to get an `aarch64` device rather soon. @zendo

Otherwise, this PR looks ready for another review from @pbsds. Thanks!
