From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/archtika: init at 1.0.1
Date: Sat, 14 Dec 2024 19:35:50 +0000
Message-ID: <365218.r2504242108@nixpkgs.nixlore.dev>
In-Reply-To: <365218@nixpkgs.nixlore.dev>
References: <365218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365218#pullrequestreview-2504242108
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's always great to see someone's first contribution is a massive NixOS module. Great work on this!

The following commits should be squashed:
- `archtika: fix allow-import-from-derivation error for npm` ➜ `archtika: init at 1.0.1`
- `nixos/manual: add archtika module to 25.05 release notes ` ➜ `nixos/archtika: init module`
- `archtika: fix formatting, add module description, remove trailing whitespace` and `archtika: refactor package and module definitions` ➜ Both the package and module commit, as appropriate.
