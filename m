From: "widlarizer" <widlarizer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.xdot: 1.3 -> 1.4
Date: Fri, 16 Aug 2024 08:24:04 +0000
Message-ID: <329455.c2293062335@nixpkgs.nixlore.dev>
In-Reply-To: <329455@nixpkgs.nixlore.dev>
References: <329455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329455#issuecomment-2293062335
X-GitHub-Login: widlarizer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow, `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` fails with `ModuleNotFoundError: No module named 'setuptools'`
