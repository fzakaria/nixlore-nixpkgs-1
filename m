From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elm-land: Rewrite and migrate from elmPackages to pkgs/by-name
Date: Sat, 15 Feb 2025 17:50:31 +0000
Message-ID: <382369.patch.9837de0da788@nixpkgs.nixlore.dev>
In-Reply-To: <382369@nixpkgs.nixlore.dev>
References: <382369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382369/commits/9837de0da7885ff76628494ba5c97384c3655623
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ilan Joselevich <personal@ilanjoselevich.com>
---
 .editorconfig                                 |    2 +-
 pkgs/by-name/el/elm-land/elm-srcs.nix         |   67 +
 pkgs/by-name/el/elm-land/package.nix          |   71 +
 pkgs/by-name/el/elm-land/registry.dat         |  Bin 0 -> 349 bytes
 .../compilers/elm/packages/node/default.nix   |   41 +-
 .../elm/packages/node/node-composition.nix    |    2 +-
 .../elm/packages/node/node-packages.json      |    1 -
 .../elm/packages/node/node-packages.nix       | 4552 ++++++++---------
 8 files changed, 2219 insertions(+), 2517 deletions(-)
 create mode 100644 pkgs/by-name/el/elm-land/elm-srcs.nix
 create mode 100644 pkgs/by-name/el/elm-land/package.nix
 create mode 100644 pkgs/by-name/el/elm-land/registry.dat

[nixlore: this patch is 336864 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/.editorconfig b/.editorconfig
diff --git a/pkgs/by-name/el/elm-land/elm-srcs.nix b/pkgs/by-name/el/elm-land/elm-srcs.nix
diff --git a/pkgs/by-name/el/elm-land/package.nix b/pkgs/by-name/el/elm-land/package.nix
diff --git a/pkgs/by-name/el/elm-land/registry.dat b/pkgs/by-name/el/elm-land/registry.dat
diff --git a/pkgs/development/compilers/elm/packages/node/default.nix b/pkgs/development/compilers/elm/packages/node/default.nix
diff --git a/pkgs/development/compilers/elm/packages/node/node-composition.nix b/pkgs/development/compilers/elm/packages/node/node-composition.nix
diff --git a/pkgs/development/compilers/elm/packages/node/node-packages.json b/pkgs/development/compilers/elm/packages/node/node-packages.json
diff --git a/pkgs/development/compilers/elm/packages/node/node-packages.nix b/pkgs/development/compilers/elm/packages/node/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/9837de0da7885ff76628494ba5c97384c3655623.patch
