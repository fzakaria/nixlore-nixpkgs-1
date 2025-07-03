From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/backrest: init
Date: Thu, 03 Jul 2025 16:00:05 +0000
Message-ID: <422093.r2983756954@nixpkgs.nixlore.dev>
In-Reply-To: <422093@nixpkgs.nixlore.dev>
References: <422093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422093#pullrequestreview-2983756954
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Ah, a couple more must-haves:
1. you forgot to source your module, that's why CI can't build the docs. i think it's in `nixos/modules/all-modules.nix` or smth
2. squash your commits 1 and 3: new files are added in one go (each), edits of new sections aren't worth a separate commit
3. rename the resulting commits according to the conventions
