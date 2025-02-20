From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Envision is missing packages
Date: Thu, 20 Feb 2025 21:08:34 +0000
Message-ID: <358664.c2672685935@nixpkgs.nixlore.dev>
In-Reply-To: <358664@nixpkgs.nixlore.dev>
References: <358664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358664#issuecomment-2672685935
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, so much for 'this evening'. I had an onslaught of psets that seem to be consuming pretty much all the free time I had, and likely will have for the next couple days. If anyone wants to debug this, the relevant files are at https://gitlab.com/gabmus/envision/-/tree/main/src/depcheck. grep for the missing dependencies, and add the necessary packages/outputs to https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/en/envision/package.nix.
