From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresql: 13.18 -> 13.20, 14.15 -> 14.17, 15.10 -> 15.12, 16.6 -> 16.8, 17.2 -> 17.4
Date: Thu, 20 Feb 2025 07:12:43 +0000
Message-ID: <382282.c2670644122@nixpkgs.nixlore.dev>
In-Reply-To: <382282@nixpkgs.nixlore.dev>
References: <382282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382282#issuecomment-2670644122
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> aarch64-darwin is in trouble: [https://hydra.nixos.org/eval/1812132?filter=postgresql\_&compare=1812115](https://hydra.nixos.org/eval/1812132?filter=postgresql%5C_&compare=1812115)

Yeah, pretty sure this will be #371242 coming to aarch64-darwin now. We haven't found a solution to this in a while, I doubt I can find one on the spot. But there is #383377, which is at least related - maybe that will help, will look into this today.

It certainly worked fine when I built the PR on the community builder, so the failures are not entirely predictable.
