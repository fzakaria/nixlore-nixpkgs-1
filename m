From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare/get-nixos-module-maintainers.nix: init
Date: Sat, 07 Jun 2025 18:05:18 +0000
Message-ID: <413097.c2952818763@nixpkgs.nixlore.dev>
In-Reply-To: <413097@nixpkgs.nixlore.dev>
References: <413097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413097#issuecomment-2952818763
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making a script was the initial goal. It becoming both upstreamable and also a proper nix function and not a shell script is a happy accident. Inlining this file in its current form into `ci/eval/compare/maintainers.nix` serves IMO no other purpose than to make the file tree in `ci/` look slightly slimmer at the expense of ergonomics. I don't mind it if you opt to do so, i am perfectly able to maintain a copy outside of nixpkgs for personal use, as i already do with [a bunch of other scripts](https://git.pvv.ntnu.no/pederbs/just-nixpkgs).

I don't understand however why you consider scripts in `ci/` illegal. If you consider this blocking i am perfectly happy to move it back to `maintainers/scripts/`
