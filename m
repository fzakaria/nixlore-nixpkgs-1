From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_haskellPackages.ghc98.ghc-syntax-highlighter:_p?= =?utf-8?q?reserve_0.0.11_for_GHC=E2=80=A6?=
Date: Sun, 07 Jul 2024 08:46:15 +0000
Message-ID: <324658.c2212373484@nixpkgs.nixlore.dev>
In-Reply-To: <324658@nixpkgs.nixlore.dev>
References: <324658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324658#issuecomment-2212373484
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our usual fix for this is to follow the newest version, e.g. use self.ghc-syntax-hlightlighter_0_0_12_0, if that’s possible, instead of increasing the number of derivations.

Have you tried if that works?
