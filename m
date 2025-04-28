From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/modules/programs/uutils-coreutils.nix
Date: Mon, 28 Apr 2025 23:13:18 +0000
Message-ID: <402632.c2836981555@nixpkgs.nixlore.dev>
In-Reply-To: <402632@nixpkgs.nixlore.dev>
References: <402632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402632#issuecomment-2836981555
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A whole module for
```nix
environment.systemPackages = [
  (lib.hiPrio pkgs.uutils-coreutils-noprefix)
];
```
seems overkill.

Also, given https://discourse.nixos.org/t/what-do-you-think-about-replacing-gnu-core-utils-with-uutils-by-default-in-nixos/61797/3?u=waffle8946, I think such a module would best live out-of-tree.
