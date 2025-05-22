From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages: Stackage LTS 23.21 -> 23.23
Date: Thu, 22 May 2025 23:50:17 +0000
Message-ID: <409961.patch.049e39229859@nixpkgs.nixlore.dev>
In-Reply-To: <409961@nixpkgs.nixlore.dev>
References: <409961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409961/commits/049e392298591a5096da6532b27e8fe358b477d5
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/hackage/pin.json               |    8 +-
 .../configuration-hackage2nix/stackage.yaml   |   86 +-
 .../haskell-modules/hackage-packages.nix      | 6997 ++++++++++-------
 3 files changed, 4174 insertions(+), 2917 deletions(-)

[nixlore: this patch is 309252 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/data/misc/hackage/pin.json b/pkgs/data/misc/hackage/pin.json
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/stackage.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/stackage.yaml
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/049e392298591a5096da6532b27e8fe358b477d5.patch
