From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.papis: 0.13 -> 0.14
Date: Mon, 18 Nov 2024 14:23:02 +0000
Message-ID: <354823.c2483193620@nixpkgs.nixlore.dev>
In-Reply-To: <354823@nixpkgs.nixlore.dev>
References: <354823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354823#issuecomment-2483193620
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Somehow the `~=` clauses on `requirements.txt` of arxiv [1] does get understood
as `==` which fails the build. It builds fine without `pyproject=true`.

The upstream used `==` as of version 2.1.0. https://github.com/lukasschwab/arxiv.py/blob/39b13caccf2e9b3b50732826e66d242379befc7f/setup.py#L14
Why not package the latest version, 2.1.3?
