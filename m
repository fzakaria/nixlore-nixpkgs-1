From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: update nixSyntaxHighlight
Date: Wed, 18 Jun 2025 03:16:50 +0000
Message-ID: <414380.c2982506069@nixpkgs.nixlore.dev>
In-Reply-To: <414380@nixpkgs.nixlore.dev>
References: <414380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414380#issuecomment-2982506069
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite the problems I had on GitHub Actions (discussed on Matrix), `nixpkgs-review` works locally (x86_64-linux) for me. But the number of build packages may be wrong? (I got ~90 on GitHub actions, but only 18 here!)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `971f03a0b9f071fe2dbf61b0db42a4470aa53b98`

---
### `x86_64-linux`

  :white_check_mark: 18 packages built:

- cabal2nix
- crip
- cvs
- cvs-fast-export
- cvs2svn
- cvs2svn.dist
- cvsps
- cvsq
- debian-devscripts
- ikiwiki-full
- luarocks-packages-updater
- luarocks-packages-updater.dist
- nano
- nano.info
- nix-prefetch-cvs
- nix-prefetch-scripts
- nix-update-source
- nix-update-source.dist
