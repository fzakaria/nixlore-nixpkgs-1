From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rke2_stable: 1.31.7+rke2r1 -> 1.31.8+rke2r1
Date: Mon, 05 May 2025 12:31:00 +0000
Message-ID: <404357.patch.80873b692a54@nixpkgs.nixlore.dev>
In-Reply-To: <404357@nixpkgs.nixlore.dev>
References: <404357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404357/commits/80873b692a54c8586c37cc899c7201e515bbc7be
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rancher/rke2/releases/tag/v1.31.8%2Brke2r1
---
 .../networking/cluster/rke2/stable/versions.nix  | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/stable/versions.nix b/pkgs/applications/networking/cluster/rke2/stable/versions.nix
index bc94b035fd06..cd45034bc8b8 100644
--- a/pkgs/applications/networking/cluster/rke2/stable/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/stable/versions.nix
@@ -1,14 +1,14 @@
 {
-  rke2Version = "1.31.7+rke2r1";
-  rke2Commit = "7b18bda1c5ec1e110cec206f9163f6aba3a2154d";
-  rke2TarballHash = "sha256-u7U5eGLTrm1mxatl3v4iCBzw/Rin8wlndSs/OKLWtiw=";
-  rke2VendorHash = "sha256-UiFpAZHic2GVvdW4RDJxH2j5N2x8ec43YFfvBDR4fyM=";
-  k8sVersion = "v1.31.7";
-  k8sImageTag = "v1.31.7-rke2r1-build20250312";
-  etcdVersion = "v3.5.19-k3s1-build20250306";
+  rke2Version = "1.31.8+rke2r1";
+  rke2Commit = "f598b218a6f58bd566d6d757a352efb8260de42e";
+  rke2TarballHash = "sha256-RwgIE2l0e6WYI6CLYwwdPFzcjKwUpr5NcQ5eFctZBYc=";
+  rke2VendorHash = "sha256-PwNzAA+1qWw8me3SXI+97B/c6qo2QsE/5n+3uPUVLCM=";
+  k8sVersion = "v1.31.8";
+  k8sImageTag = "v1.31.8-rke2r1-build20250423";
+  etcdVersion = "v3.5.21-k3s1-build20250411";
   pauseVersion = "3.6";
   ccmVersion = "v1.31.2-0.20241016053446-0955fa330f90-build20241016";
-  dockerizedVersion = "v1.31.7-rke2r1";
+  dockerizedVersion = "v1.31.8-rke2r1";
   golangVersion = "go1.23.6";
   eol = "2025-10-28";
 }
