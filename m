From: "zxexz" <eric@genhealth.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fix json formatting. revert cudaPackages_12 version (current cudnn in nixpkgs, supports up to 12.3, need to upgrade to latest)
Date: Mon, 24 Jun 2024 01:26:56 +0000
Message-ID: <322075.patch.e53d176f272f@nixpkgs.nixlore.dev>
In-Reply-To: <322075@nixpkgs.nixlore.dev>
References: <322075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322075/commits/e53d176f272fb8351799ee922b0930cc27dcbf0e
X-GitHub-Login: zxexz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda/manifests/feature_12.4.1.json        | 3184 ++++++++---------
 .../cuda/manifests/feature_12.5.0.json        | 2584 ++++++-------
 .../cuda/manifests/redistrib_12.4.1.json      | 2238 ++++++------
 .../cuda/manifests/redistrib_12.5.0.json      | 1878 +++++-----
 .../cutensor/manifests/feature_2.0.1.json     |   82 +-
 .../cutensor/manifests/redistrib_2.0.1.json   |   58 +-
 pkgs/top-level/all-packages.nix               |    2 +-
 7 files changed, 5013 insertions(+), 5013 deletions(-)

[nixlore: this patch is 299788 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_12.4.1.json b/pkgs/development/cuda-modules/cuda/manifests/feature_12.4.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_12.5.0.json b/pkgs/development/cuda-modules/cuda/manifests/feature_12.5.0.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.4.1.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.4.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.5.0.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.5.0.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/feature_2.0.1.json b/pkgs/development/cuda-modules/cutensor/manifests/feature_2.0.1.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_2.0.1.json b/pkgs/development/cuda-modules/cutensor/manifests/redistrib_2.0.1.json
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/e53d176f272fb8351799ee922b0930cc27dcbf0e.patch
