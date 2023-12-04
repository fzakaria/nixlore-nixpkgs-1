From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.z3-solver: rename from z3
Date: Mon, 04 Dec 2023 20:21:00 +0000
Message-ID: <271924.r1763325244@nixpkgs.nixlore.dev>
In-Reply-To: <271924@nixpkgs.nixlore.dev>
References: <271924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271924#pullrequestreview-1763325244
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those two modules should be adjusted.

```bash
$ git grep z3-solver
pkgs/development/python-modules/claripy/default.nix:      --replace "z3-solver==4.10.2.0" ""
pkgs/development/python-modules/deal-solver/default.nix:      --replace "\"z3-solver\"," "" \
```
