From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rke2_latest: 1.32.3+rke2r1 -> 1.32.4+rke2r1
Date: Mon, 05 May 2025 12:31:01 +0000
Message-ID: <404357.patch.23fe5a99e3c3@nixpkgs.nixlore.dev>
In-Reply-To: <404357@nixpkgs.nixlore.dev>
References: <404357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404357/commits/23fe5a99e3c3e2a6f561565186d52b6d1c3e9d0b
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rancher/rke2/releases/tag/v1.32.4%2Brke2r1
---
 .../networking/cluster/rke2/latest/versions.nix  | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/latest/versions.nix b/pkgs/applications/networking/cluster/rke2/latest/versions.nix
index 51ad6245208c..0c291e6c6e32 100644
--- a/pkgs/applications/networking/cluster/rke2/latest/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/latest/versions.nix
@@ -1,14 +1,14 @@
 {
-  rke2Version = "1.32.3+rke2r1";
-  rke2Commit = "18005e93ee0b015b78be47cf6515ae6d3a9afd55";
-  rke2TarballHash = "sha256-rDqSq38WoNN+9dMPTg/iteqkfX/pnlRtzt1HmhkAbRI=";
-  rke2VendorHash = "sha256-GwwNXW4JmhvO47V9SysOiKTfK2z55PkWpTDUE2qJgpA=";
-  k8sVersion = "v1.32.3";
-  k8sImageTag = "v1.32.3-rke2r1-build20250312";
-  etcdVersion = "v3.5.19-k3s1-build20250306";
+  rke2Version = "1.32.4+rke2r1";
+  rke2Commit = "4e465c0f03edba9a2af3b3c77d09840d3f7681ef";
+  rke2TarballHash = "sha256-xG/x6UjvL7VjLw14k4lduB6ODWUfXs3/z9BWO28BKAM=";
+  rke2VendorHash = "sha256-HYlfM8/X0BFNea1MySoB8JuSCOZW3FVM5FogLfAuj0c=";
+  k8sVersion = "v1.32.4";
+  k8sImageTag = "v1.32.4-rke2r1-build20250423";
+  etcdVersion = "v3.5.21-k3s1-build20250411";
   pauseVersion = "3.6";
   ccmVersion = "v1.32.0-rc3.0.20241220224140-68fbd1a6b543-build20250101";
-  dockerizedVersion = "v1.32.3-rke2r1";
+  dockerizedVersion = "v1.32.4-rke2r1";
   golangVersion = "go1.23.6";
   eol = "2026-02-28";
 }
