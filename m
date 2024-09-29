From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rke2: 1.30.4+rke2r1 -> 1.30.5+rke2r1
Date: Sun, 29 Sep 2024 17:58:41 +0000
Message-ID: <345335.patch.e1842e234e0f@nixpkgs.nixlore.dev>
In-Reply-To: <345335@nixpkgs.nixlore.dev>
References: <345335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345335/commits/e1842e234e0f38e7f22e90912932aa26399607fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cluster/rke2/stable/versions.nix           | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/stable/versions.nix b/pkgs/applications/networking/cluster/rke2/stable/versions.nix
index ee2c9ceebc1f..d589a4c019b5 100644
--- a/pkgs/applications/networking/cluster/rke2/stable/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/stable/versions.nix
@@ -1,14 +1,14 @@
 {
-  rke2Version = "1.30.4+rke2r1";
-  rke2RepoSha256 = "1daxs8gxy775qn1yrf7zh77cyaj3nn3qlwj0vjqfpbv1gpkimfyi";
-  rke2Commit = "9517eea519b780e154dd791c555c698e84a0e5cd";
-  rke2VendorHash = "sha256-Q+Wt4Hyp6VyxfCXNsRQMyAo0QCGWhnY9tcV/NQrrSEY=";
-  k8sVersion = "v1.30.4";
-  k8sImageTag = "v1.30.4-rke2r1-build20240815";
+  rke2Version = "1.30.5+rke2r1";
+  rke2RepoSha256 = "0n4vyii8jydf7rdky9c6fvhxpdaa1yz9w63jsz8b7xsbv56bp5rb";
+  rke2Commit = "0c83bc82315cd61664880d0b52a7e070e9fbd623";
+  rke2VendorHash = "sha256-QIcVyWnedKNF10OqJ2WmZqZeKA+8hvwDQ4Pl+WUOEJY=";
+  k8sVersion = "v1.30.5";
+  k8sImageTag = "v1.30.5-rke2r1-build20240912";
   etcdVersion = "v3.5.13-k3s1";
   pauseVersion = "3.6";
-  ccmVersion = "v1.29.3-build20240515";
-  dockerizedVersion = "v1.30.4-dev.877838a0-dirty";
-  golangVersion = "go1.22.5";
+  ccmVersion = "v1.30.4-build20240910";
+  dockerizedVersion = "v1.30.5-dev.";
+  golangVersion = "go1.22.6";
   eol = "2025-06-28";
 }
