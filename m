From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rke2_latest: 1.30.3+rke2r1 -> 1.31.0+rke2r1
Date: Tue, 27 Aug 2024 09:41:48 +0000
Message-ID: <337675.patch.398cfa779146@nixpkgs.nixlore.dev>
In-Reply-To: <337675@nixpkgs.nixlore.dev>
References: <337675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337675/commits/398cfa7791461d398f0a2598c0fb9f34ae56e539
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/rke2/latest/versions.nix  | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/latest/versions.nix b/pkgs/applications/networking/cluster/rke2/latest/versions.nix
index 9cf3dfe955d7..f04ea8df2eb0 100644
--- a/pkgs/applications/networking/cluster/rke2/latest/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/latest/versions.nix
@@ -1,14 +1,14 @@
 {
-  rke2Version = "1.30.3+rke2r1";
-  rke2RepoSha256 = "1ix7mm11j9ir9xz0yypznja5mcbizibclh314sgcsfxhg39w4a70";
-  rke2Commit = "e742dc53b463d205773cfb25633309671ce6777c";
-  rke2VendorHash = "sha256-6ma0t0ElZ13VTS/aK5AknJ00F45kZXn36b5sePK2wh0=";
-  k8sVersion = "v1.30.3";
-  k8sImageTag = "v1.30.3-rke2r1-build20240717";
+  rke2Version = "1.31.0+rke2r1";
+  rke2RepoSha256 = "1xf7yhpfwiydhl31dd8wc2bhq0j470ad8vazjzzsl76skcy07rbc";
+  rke2Commit = "4bf1156f41631dc0e81d66a6834a53d14b48aaef";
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
