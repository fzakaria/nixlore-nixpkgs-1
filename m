From: "Kalle Fagerberg" <kalle.fagerberg@riskident.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kubecolor: 0.3.3 -> 0.4.0
Date: Wed, 04 Sep 2024 22:15:41 +0000
Message-ID: <339640.patch.5a6b103c46aa@nixpkgs.nixlore.dev>
In-Reply-To: <339640@nixpkgs.nixlore.dev>
References: <339640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339640/commits/5a6b103c46aa8f091eda0917b367fbd61ffe5776
X-GitHub-Login: applejag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kubecolor/kubecolor/releases/tag/v0.4.0
---
 pkgs/applications/networking/cluster/kubecolor/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kubecolor/default.nix b/pkgs/applications/networking/cluster/kubecolor/default.nix
index ecd24e4afbe8..b26453044327 100644
--- a/pkgs/applications/networking/cluster/kubecolor/default.nix
+++ b/pkgs/applications/networking/cluster/kubecolor/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "kubecolor";
-  version = "0.3.3";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-VGpyYc6YmRr58OSRQvWTo4f8ku8L1/gn0ilbQSotO2k=";
+    sha256 = "sha256-jOFeTAfV7X8+z+DBOBOFVcspxZ8QssKFWRGK9HnqBO0=";
   };
 
-  vendorHash = "sha256-Gzz+mCEMQCcLwTiGMB8/nXk7HDAEGkEapC/VOyXrn/Q=";
+  vendorHash = "sha256-b99HAM1vsncq9Q5XJiHZHyv7bjQs6GGyNAMONmGpxms=";
 
   ldflags = [ "-s" "-w" "-X main.Version=${version}" ];
 
