From: "Peter Becich" <peterbecich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] all-cabal-hashes: 2024-02-12T23:23:22Z->2024-03-08T00:51:13Z
Date: Fri, 08 Mar 2024 03:05:28 +0000
Message-ID: <294195.patch.3c5c7e0e069e@nixpkgs.nixlore.dev>
In-Reply-To: <294195@nixpkgs.nixlore.dev>
References: <294195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294195/commits/3c5c7e0e069ef6cf512e70434322020f482530c2
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
./maintainers/scripts/haskell/update-hackage.sh
./maintainers/scripts/haskell/regenerate-hackage-packages.sh
```
---
 pkgs/data/misc/hackage/pin.json               |    8 +-
 .../haskell-modules/configuration-common.nix  |    2 +-
 .../transitive-broken.yaml                    |    9 +-
 .../haskell-modules/hackage-packages.nix      | 3802 +++++++++++++----
 4 files changed, 2946 insertions(+), 875 deletions(-)

[nixlore: this patch is 274150 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/data/misc/hackage/pin.json b/pkgs/data/misc/hackage/pin.json
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/3c5c7e0e069ef6cf512e70434322020f482530c2.patch
