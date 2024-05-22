From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidiaPackages.beta: 550.40.07 -> 555.42.02
Date: Wed, 22 May 2024 11:49:07 +0000
Message-ID: <313440.c2124599313@nixpkgs.nixlore.dev>
In-Reply-To: <313440@nixpkgs.nixlore.dev>
References: <313440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313440#issuecomment-2124599313
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that you'll probably end up compiling a looot of stuff locally if you directly use this branch, since it is based on a rather recent commit. I'd recommend cloning `nixpkgs` locally and then rebasing the 3 commits here onto i.e. `nixos-unstable` so that the majority of packages come from cache.

I usually base these commits on `nixos-unstable` anyway, since I don't want to compile a bajillion kernels to verify it compiles. :)
Use the `--checkout commit` flag on `nixpkgs-review` to skip the merge with the latest `master`.

> We should use `nixfmt-rfc-style` instead of `nixpkgs-fmt` now, otherwise LGTM.

Applied
