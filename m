From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: Multiple python versions collision
Date: Wed, 01 Jan 2025 17:14:39 +0000
Message-ID: <369997.c2567083108@nixpkgs.nixlore.dev>
In-Reply-To: <369997@nixpkgs.nixlore.dev>
References: <369997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369997#issuecomment-2567083108
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Add both `pkgs.python39` and `pkgs.python312` to a build environment (`home-manager` for me).

I mean... don't do that? Use dev shells instead.

https://nix.dev/tutorials/first-steps/declarative-shell

The collision is 100% expected here, both packages will have similar binaries that are competing. And adding them to your HM config destroys one of nix's main benefits (dev shells).
