From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.tree-sitter: 0.20.2 -> 0.20.4
Date: Tue, 21 Nov 2023 02:10:03 +0000
Message-ID: <268818.c1820100913@nixpkgs.nixlore.dev>
In-Reply-To: <268818@nixpkgs.nixlore.dev>
References: <268818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268818#issuecomment-1820100913
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 268818` at bfa945c7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- textual-paint

  16 packages built successfully:

- bitbake-language-server
- browsr
- dooit
- frogmouth
- python310Packages.manifestoo
- python310Packages.textual
- python310Packages.textual-dev
- python310Packages.textual-universal-directorytree
- python310Packages.tree-sitter
- python311Packages.manifestoo
- python311Packages.textual
- python311Packages.textual-dev
- python311Packages.textual-universal-directorytree
- python311Packages.tree-sitter
- upiano
- zeekscript

--------

Result of `nixpkgs-review pr 268818` at bfa945c7 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- browsr

  3 packages failed to build:

- python310Packages.textual-dev <https://gist.github.com/natsukium/9e59ebf3bf02e6503d2708655959a607>
- python311Packages.textual-dev <https://gist.github.com/natsukium/4daaa2bb46386f3a1be88599cb3468d1>
- textual-paint

  13 packages built successfully:

- bitbake-language-server
- dooit
- frogmouth
- python310Packages.manifestoo
- python310Packages.textual
- python310Packages.textual-universal-directorytree
- python310Packages.tree-sitter
- python311Packages.manifestoo
- python311Packages.textual
- python311Packages.textual-universal-directorytree
- python311Packages.tree-sitter
- upiano
- zeekscript
