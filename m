From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dm-tree: cleanup
Date: Wed, 26 Mar 2025 08:58:26 +0000
Message-ID: <393216.c2753650980@nixpkgs.nixlore.dev>
In-Reply-To: <393216@nixpkgs.nixlore.dev>
References: <393216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393216#issuecomment-2753650980
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builds now somehow, strange

```bash
@nixos ➜ nixpkgs git:(dm-tree/fix) 
$ nix-build ./. -A python312Packages.orbax-checkpoint 
/nix/store/0g6p73d19vasyq494k3swp6pwx6lc8qz-python3.12-orbax-checkpoint-0.11.10
```
