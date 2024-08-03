From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling submodules for self doesn't work when referencing github repo from `nix run`
Date: Sat, 03 Aug 2024 22:20:14 +0000
Message-ID: <332073.c2267175645@nixpkgs.nixlore.dev>
In-Reply-To: <332073@nixpkgs.nixlore.dev>
References: <332073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332073#issuecomment-2267175645
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. https://github.com/NixOS/nix is probably a better place for this issue.
Because there is not much related to nixpkgs in how `nix` handles `nix run`, flakes or submodules.
2. You may need to use `git` instead of `github` for `nix` to handle submodules correctly even with `?submodules=1`:
`nix run 'git+https://github.com/ElrohirGT/Gr-ficasComputador?submodules=1#hornystein'`
