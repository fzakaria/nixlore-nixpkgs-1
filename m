From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rke2_1_32: 1.32.1+rke2r1 -> 1.32.2+rke2r1
Date: Mon, 03 Mar 2025 21:24:57 +0000
Message-ID: <386838.patch.722b74c480e9@nixpkgs.nixlore.dev>
In-Reply-To: <386838@nixpkgs.nixlore.dev>
References: <386838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386838/commits/722b74c480e978f1ba5c363306a0b86f4df5a1d1
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rancher/rke2/releases/tag/v1.32.2%2Brke2r1
---
 .../networking/cluster/rke2/1_32/versions.nix      | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/1_32/versions.nix b/pkgs/applications/networking/cluster/rke2/1_32/versions.nix
index a0ffa83fe29b..b7ac710b54a6 100644
--- a/pkgs/applications/networking/cluster/rke2/1_32/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/1_32/versions.nix
@@ -1,11 +1,11 @@
 {
-  rke2Version = "1.32.1+rke2r1";
-  rke2Commit = "c0f7be4407cf2c437cacfe735e5c943e827f2ff8";
-  rke2TarballHash = "sha256-clZpTnMnj2PRDDYz7+r11RlyX2ExwsE1Tmdt3/kUmtE=";
-  rke2VendorHash = "sha256-aIB2fRkccx5fXMnFxZ+tirXp5gg8o/h/a6Lgc+EG4L4=";
-  k8sImageTag = "v1.32.1-rke2r1-build20250115";
-  etcdVersion = "v3.5.16-k3s1-build20241106";
+  rke2Version = "1.32.2+rke2r1";
+  rke2Commit = "8a5c3a23c25cc9b423a303be5f4f1c0e8b885726";
+  rke2TarballHash = "sha256-9sNlOkzPCTqHSqaphuSUsfRpS39QYcTDHgjMuYdircc=";
+  rke2VendorHash = "sha256-fECmrfLayXRhACH7YkuIAUVFqSyPpy/JZb2ZPvITfqQ=";
+  k8sImageTag = "v1.32.2-rke2r1-build20250213";
+  etcdVersion = "v3.5.18-k3s1-build20250210";
   pauseVersion = "3.6";
   ccmVersion = "v1.32.0-rc3.0.20241220224140-68fbd1a6b543-build20250101";
-  dockerizedVersion = "v1.32.1-rke2r1";
+  dockerizedVersion = "v1.32.2-rke2r1";
 }
