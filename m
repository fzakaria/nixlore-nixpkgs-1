From: "Neyts Zupan" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix elm-pages and elm-land builds
Date: Fri, 27 Sep 2024 12:20:03 +0000
Message-ID: <344866.patch.47c0dbd84e7a@nixpkgs.nixlore.dev>
In-Reply-To: <344866@nixpkgs.nixlore.dev>
References: <344866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344866/commits/47c0dbd84e7afbeb1b2fc2114dda59d8ecada4be
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

authored mostly by @domenkozar
---
 .../compilers/elm/packages/node/default.nix   |   16 +
 .../elm/packages/node/elm-pages/default.nix   |   22 +-
 .../packages/node/generate-node-packages.sh   |    2 +
 .../elm/packages/node/node-composition.nix    |    2 +-
 .../elm/packages/node/node-packages.nix       | 4141 ++++++++---------
 5 files changed, 2046 insertions(+), 2137 deletions(-)

[nixlore: this patch is 324217 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/compilers/elm/packages/node/default.nix b/pkgs/development/compilers/elm/packages/node/default.nix
diff --git a/pkgs/development/compilers/elm/packages/node/elm-pages/default.nix b/pkgs/development/compilers/elm/packages/node/elm-pages/default.nix
diff --git a/pkgs/development/compilers/elm/packages/node/generate-node-packages.sh b/pkgs/development/compilers/elm/packages/node/generate-node-packages.sh
diff --git a/pkgs/development/compilers/elm/packages/node/node-composition.nix b/pkgs/development/compilers/elm/packages/node/node-composition.nix
diff --git a/pkgs/development/compilers/elm/packages/node/node-packages.nix b/pkgs/development/compilers/elm/packages/node/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/47c0dbd84e7afbeb1b2fc2114dda59d8ecada4be.patch
