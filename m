From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvim-tree-sitter.withAllGrammars`: tree sitter grammars are missing
Date: Fri, 21 Jun 2024 14:16:28 +0000
Message-ID: <319784.c2182842626@nixpkgs.nixlore.dev>
In-Reply-To: <319784@nixpkgs.nixlore.dev>
References: <319784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319784#issuecomment-2182842626
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto I have been trying to understand the `update.py` script and I'm a bit confused about the `lockfile.json` - where is it supposed to come from, there's nothing like that checked out in `nixpkgs` and the script just tries to load it. it's very confusing to me.
