From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rke2_1_31: 1.31.5+rke2r1 -> 1.31.6+rke2r1
Date: Mon, 03 Mar 2025 21:24:54 +0000
Message-ID: <386837.patch.dce90335fb23@nixpkgs.nixlore.dev>
In-Reply-To: <386837@nixpkgs.nixlore.dev>
References: <386837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386837/commits/dce90335fb2334d152cee2d57f8ac6ff612590b3
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rancher/rke2/releases/tag/v1.31.6%2Brke2r1
---
 .../networking/cluster/rke2/1_31/versions.nix      | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/1_31/versions.nix b/pkgs/applications/networking/cluster/rke2/1_31/versions.nix
index 9fcc4fd66b7f..3de4683cd6a3 100644
--- a/pkgs/applications/networking/cluster/rke2/1_31/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/1_31/versions.nix
@@ -1,11 +1,11 @@
 {
-  rke2Version = "1.31.5+rke2r1";
-  rke2Commit = "08e198bbe3f0b8d4c9b0af4d92085c06bb94aa89";
-  rke2TarballHash = "sha256-GG1GOs/kLWDCvc/+l0ymRpJzEthIyGpampCjvfnEPB8=";
-  rke2VendorHash = "sha256-xWqMidOWiLgJXp6AEITkyOieLw4yi1JMmi80YS4RNy0=";
-  k8sImageTag = "v1.31.5-rke2r1-build20250115";
-  etcdVersion = "v3.5.16-k3s1-build20241106";
+  rke2Version = "1.31.6+rke2r1";
+  rke2Commit = "f75cdf813703af4bc224b91bfb3c48d10aeb9fd0";
+  rke2TarballHash = "sha256-6HMF3EngR2S8LTpMq4b3B1ZUiBUJO8D3fhwaNMuAuPc=";
+  rke2VendorHash = "sha256-ug1dO4t/QfPpg3mobCIJWb8/MERUoP9tEMlKRKZigXo=";
+  k8sImageTag = "v1.31.6-rke2r1-build20250213";
+  etcdVersion = "v3.5.18-k3s1-build20250210";
   pauseVersion = "3.6";
   ccmVersion = "v1.31.2-0.20241016053446-0955fa330f90-build20241016";
-  dockerizedVersion = "v1.31.5-rke2r1";
+  dockerizedVersion = "v1.31.6-rke2r1";
 }
