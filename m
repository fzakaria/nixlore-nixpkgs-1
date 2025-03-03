From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rke2_1_29: 1.29.13+rke2r1 -> 1.29.14+rke2r1
Date: Mon, 03 Mar 2025 21:25:25 +0000
Message-ID: <386839.patch.7d71d994cac2@nixpkgs.nixlore.dev>
In-Reply-To: <386839@nixpkgs.nixlore.dev>
References: <386839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386839/commits/7d71d994cac2414ebbaa2af78306ad3955568546
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rancher/rke2/releases/tag/v1.29.14%2Brke2r1
---
 .../networking/cluster/rke2/1_29/versions.nix      | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/cluster/rke2/1_29/versions.nix b/pkgs/applications/networking/cluster/rke2/1_29/versions.nix
index 64f32eaeee5c..778b8e11ef97 100644
--- a/pkgs/applications/networking/cluster/rke2/1_29/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/1_29/versions.nix
@@ -1,11 +1,11 @@
 {
-  rke2Version = "1.29.13+rke2r1";
-  rke2Commit = "00803ef95072be9d13b6e52a56fa9b6d9e7b0a51";
-  rke2TarballHash = "sha256-1OphaTrEU2MvV0kdEyxomRGgbl/YSVikcYtLuL3QnBI=";
-  rke2VendorHash = "sha256-6XczvyQMqYqHHu+cSsmXsi7zMG128ZwiAHr482qQqpI=";
-  k8sImageTag = "v1.29.13-rke2r1-build20250117";
-  etcdVersion = "v3.5.16-k3s1-build20241106";
+  rke2Version = "1.29.14+rke2r1";
+  rke2Commit = "700728b7c1efe5db28004c747819b635254e9a91";
+  rke2TarballHash = "sha256-K1Yn85NBl4t0OwaETfqgeZVIgAzbLevY0lyOHs5YwfM=";
+  rke2VendorHash = "sha256-WG++RPbIhDNnd9BRbEop4qtDcaKJTUz+YzeygZfDxLI=";
+  k8sImageTag = "v1.29.14-rke2r1-build20250213";
+  etcdVersion = "v3.5.18-k3s1-build20250210";
   pauseVersion = "3.6";
   ccmVersion = "v1.29.10-0.20241016053521-9510ac25fefb-build20241016";
-  dockerizedVersion = "v1.29.13-rke2r1";
+  dockerizedVersion = "v1.29.14-rke2r1";
 }
