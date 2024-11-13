From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages: deprecate 'format = "other/pyproject"'
Date: Wed, 13 Nov 2024 14:32:25 +0000
Message-ID: <355654.c2473790870@nixpkgs.nixlore.dev>
In-Reply-To: <355654@nixpkgs.nixlore.dev>
References: <355654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355654#issuecomment-2473790870
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You need tree-sitter and a Nix evaluator. Not impossible but will be more complex than a simple grep.

Good point. Yes, I have a fork of `nixpkgs-lint`.
https://github.com/nix-community/nixpkgs-lint/compare/master...natsukium:nixpkgs-lint:python
