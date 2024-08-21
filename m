From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rke2_testing: 1.30.3-rc5+rke2r1 -> 1.31.0-rc1+rke2r1
Date: Wed, 21 Aug 2024 06:27:24 +0000
Message-ID: <336273.patch.ceece79d5592@nixpkgs.nixlore.dev>
In-Reply-To: <336273@nixpkgs.nixlore.dev>
References: <336273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336273/commits/ceece79d5592ed96375252dea70b9a7c0dce8b0a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/rke2/testing/versions.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/testing/versions.nix b/pkgs/applications/networking/cluster/rke2/testing/versions.nix
index 1ba579e917ed..1801831584d1 100644
--- a/pkgs/applications/networking/cluster/rke2/testing/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/testing/versions.nix
@@ -1,14 +1,14 @@
 {
-  rke2Version = "1.30.3-rc5+rke2r1";
-  rke2RepoSha256 = "1ix7mm11j9ir9xz0yypznja5mcbizibclh314sgcsfxhg39w4a70";
-  rke2Commit = "e742dc53b463d205773cfb25633309671ce6777c";
-  rke2VendorHash = "sha256-6ma0t0ElZ13VTS/aK5AknJ00F45kZXn36b5sePK2wh0=";
-  k8sVersion = "v1.30.3";
-  k8sImageTag = "v1.30.3-rke2r1-build20240717";
+  rke2Version = "1.31.0-rc1+rke2r1";
+  rke2RepoSha256 = "0mfl01rv6xn2kg2739215j9hsyym16mgp92bqsz0hkpfm61dd96j";
+  rke2Commit = "3acd10e9389fa930860896ca6ed925a15dff61a3";
+  rke2VendorHash = "sha256-/ALzC2fYYI+DbF+2TSNBiMy57T8wfXGPpdyKtbqdrtE=";
+  k8sVersion = "v1.31.0";
+  k8sImageTag = "v1.31.0-rke2r1-build20240815";
   etcdVersion = "v3.5.13-k3s1";
   pauseVersion = "3.6";
   ccmVersion = "v1.29.3-build20240515";
-  dockerizedVersion = "v1.30.3-dev.";
+  dockerizedVersion = "v1.31.0-dev.";
   golangVersion = "go1.22.5";
-  eol = "2025-06-28";
+  eol = "2025-10-28";
 }
