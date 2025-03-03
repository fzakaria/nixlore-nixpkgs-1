From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rke2_1_30: 1.30.9+rke2r1 -> 1.30.10+rke2r1
Date: Mon, 03 Mar 2025 21:24:51 +0000
Message-ID: <386836.patch.2c18aaf1d2d0@nixpkgs.nixlore.dev>
In-Reply-To: <386836@nixpkgs.nixlore.dev>
References: <386836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386836/commits/2c18aaf1d2d0a11fc3ea73b707a61aebd4ba05f6
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rancher/rke2/releases/tag/v1.30.10%2Brke2r1
---
 .../networking/cluster/rke2/1_30/versions.nix      | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/1_30/versions.nix b/pkgs/applications/networking/cluster/rke2/1_30/versions.nix
index 8ff0e4f20431..6565e4b3550d 100644
--- a/pkgs/applications/networking/cluster/rke2/1_30/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/1_30/versions.nix
@@ -1,11 +1,11 @@
 {
-  rke2Version = "1.30.9+rke2r1";
-  rke2Commit = "bfd23524f32a4d9fa6f19ab58a2d47572e56f813";
-  rke2TarballHash = "sha256-/WVKmK9ZackY9ULST0zFi/RRwA4ZR3u1DXULWTc6G3o=";
-  rke2VendorHash = "sha256-kghiYswm3s7bILGp8t452jx84MY73EF9OTaWdncFr34=";
-  k8sImageTag = "v1.30.9-rke2r1-build20250116";
-  etcdVersion = "v3.5.16-k3s1-build20241106";
+  rke2Version = "1.30.10+rke2r1";
+  rke2Commit = "b83bb8e150236c43aa3d52d31523feb879d09911";
+  rke2TarballHash = "sha256-YpF2SBIH3GwWOtSIbIZb88Nd1GNUvOmbgeyNDKAo+qU=";
+  rke2VendorHash = "sha256-aExBaQuqW2ZNCniHjur5OcvBogC4zofn5UNQS8gHSrA=";
+  k8sImageTag = "v1.30.10-rke2r1-build20250213";
+  etcdVersion = "v3.5.18-k3s1-build20250210";
   pauseVersion = "3.6";
   ccmVersion = "v1.30.6-0.20241016053533-5ec454f50e7a-build20241016";
-  dockerizedVersion = "v1.30.9-rke2r1";
+  dockerizedVersion = "v1.30.10-rke2r1";
 }
