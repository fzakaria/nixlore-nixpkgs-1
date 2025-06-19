From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulsarctl: 4.0.4.3 -> 4.2.0-SNAPSHOT
Date: Thu, 19 Jun 2025 09:49:11 +0000
Message-ID: <418117.patch.3dd998ce7bd6@nixpkgs.nixlore.dev>
In-Reply-To: <418117@nixpkgs.nixlore.dev>
References: <418117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418117/commits/3dd998ce7bd6465c7c38462cd698f64626c35dfe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulsarctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pu/pulsarctl/package.nix b/pkgs/by-name/pu/pulsarctl/package.nix
index 224c3ecbed67..5ff7b4da5974 100644
--- a/pkgs/by-name/pu/pulsarctl/package.nix
+++ b/pkgs/by-name/pu/pulsarctl/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule rec {
   pname = "pulsarctl";
-  version = "4.0.4.3";
+  version = "4.2.0-SNAPSHOT";
 
   src = fetchFromGitHub {
     owner = "streamnative";
     repo = "pulsarctl";
     rev = "v${version}";
-    hash = "sha256-acNd3nF1nHkYlw7tPoD01IjEc97dLvyAZ7yC1UDWN7s=";
+    hash = "sha256-seUVqM/v7BNSABIkbogX7rGyrGijqqs6Pa+tmFiv0fE=";
   };
 
-  vendorHash = "sha256-AruXsUIKeUMcojf0XF1ZEaZ2LlXDwCp2n82RN5e0Rj8=";
+  vendorHash = "sha256-mUvmtxumtm5vun6+MHtC8ILQ56jDGrwrt/7q1Zh2gNY=";
 
   nativeBuildInputs = [ installShellFiles ];
 
