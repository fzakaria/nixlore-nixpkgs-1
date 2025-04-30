From: "JJ Brown" <jj.brown@oracle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] Re-run of generate.sh prior to adding package
Date: Wed, 30 Apr 2025 20:59:19 +0000
Message-ID: <403154.patch.820c366394e9@nixpkgs.nixlore.dev>
In-Reply-To: <403154@nixpkgs.nixlore.dev>
References: <403154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403154/commits/820c366394e9bf88bfbcc5623f7a44fe05816d3d
X-GitHub-Login: JJatOracle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/node-packages/composition.nix |    26 +-
 pkgs/development/node-packages/node-env.nix   |   536 +-
 .../node-packages/node-packages.nix           | 18523 +++++++---------
 3 files changed, 7687 insertions(+), 11398 deletions(-)

[nixlore: this patch is 923038 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/composition.nix b/pkgs/development/node-packages/composition.nix
diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/820c366394e9bf88bfbcc5623f7a44fe05816d3d.patch
