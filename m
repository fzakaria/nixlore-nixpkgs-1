From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.python-lsp-ruff: 1.6.0 -> 2.0.0
Date: Mon, 27 Nov 2023 01:31:53 +0000
Message-ID: <270201.r1749488293@nixpkgs.nixlore.dev>
In-Reply-To: <270201@nixpkgs.nixlore.dev>
References: <270201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270201#pullrequestreview-1749488293
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We need to add `cattrs` to propagatedBuildInputs.
https://github.com/python-lsp/python-lsp-ruff/blob/a4fac0281546d7d189211c01da6342037de6fa24/pyproject.toml#L18

I think it is hard to notice because checkPhase is not running.
