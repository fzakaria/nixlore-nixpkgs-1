From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_haskell_generic-builder:_fix_issues_with_GHC=5F?= =?utf-8?q?PACKAGE=5FPATH_in_checkPha=E2=80=A6?=
Date: Wed, 15 May 2024 12:21:26 +0000
Message-ID: <311912.c2112380899@nixpkgs.nixlore.dev>
In-Reply-To: <311912@nixpkgs.nixlore.dev>
References: <311912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311912#issuecomment-2112380899
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm.
`nix build .#haskell.packages.ghc910.th-abstraction_0_7_0_0` fails before and succeeds after.
