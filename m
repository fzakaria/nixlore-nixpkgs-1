From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go_1_23 is not exported for non-Darwin systems
Date: Mon, 23 Sep 2024 10:13:43 +0000
Message-ID: <343923.c2367780662@nixpkgs.nixlore.dev>
In-Reply-To: <343923@nixpkgs.nixlore.dev>
References: <343923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343923#issuecomment-2367780662
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix registry list | grep nixpkgs
system flake:nixpkgs path:/nix/store/1h99qq6970gkx3j0m9w4yrrl9y99y1nk-source
global flake:nixpkgs github:NixOS/nixpkgs/nixpkgs-unstable
```

Definitely somewhat odd
`nix search github:nixos/nixpkgs go_1_23` find the correct version, so the tarball pulled via `nix search nixpkgs ...` seems to be outdated and not updating.
