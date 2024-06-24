From: "zxexz" <eric@genhealth.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] fmt
Date: Mon, 24 Jun 2024 01:26:53 +0000
Message-ID: <322075.patch.a39bea9fd87e@nixpkgs.nixlore.dev>
In-Reply-To: <322075@nixpkgs.nixlore.dev>
References: <322075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322075/commits/a39bea9fd87eda77f815072cb534545065afe181
X-GitHub-Login: zxexz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda/manifests/feature_12.4.1.json        | 3184 ++++++++---------
 .../cuda/manifests/feature_12.5.0.json        | 2584 ++++++-------
 .../cuda/manifests/redistrib_12.4.1.json      | 2408 ++++++-------
 .../cuda/manifests/redistrib_12.5.0.json      | 2048 +++++------
 .../cuda-modules/cuda/overrides.nix           |  137 +-
 .../cuda-modules/cutensor/extension.nix       |   26 +-
 .../cutensor/manifests/feature_2.0.1.json     |   82 +-
 .../cutensor/manifests/redistrib_2.0.1.json   |   68 +-
 8 files changed, 5270 insertions(+), 5267 deletions(-)

[nixlore: this patch is 319601 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_12.4.1.json b/pkgs/development/cuda-modules/cuda/manifests/feature_12.4.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/feature_12.5.0.json b/pkgs/development/cuda-modules/cuda/manifests/feature_12.5.0.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.4.1.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.4.1.json
diff --git a/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.5.0.json b/pkgs/development/cuda-modules/cuda/manifests/redistrib_12.5.0.json
diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
diff --git a/pkgs/development/cuda-modules/cutensor/extension.nix b/pkgs/development/cuda-modules/cutensor/extension.nix
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/feature_2.0.1.json b/pkgs/development/cuda-modules/cutensor/manifests/feature_2.0.1.json
diff --git a/pkgs/development/cuda-modules/cutensor/manifests/redistrib_2.0.1.json b/pkgs/development/cuda-modules/cutensor/manifests/redistrib_2.0.1.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/a39bea9fd87eda77f815072cb534545065afe181.patch
