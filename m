From: "sils" <sils@sils.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] invidious-router: 1.0 -> 1.1
Date: Sun, 25 Feb 2024 16:22:29 +0000
Message-ID: <291384.patch.488c293cbdc1@nixpkgs.nixlore.dev>
In-Reply-To: <291384@nixpkgs.nixlore.dev>
References: <291384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291384/commits/488c293cbdc1135b4cd0248189226ee7989dd3ed
X-GitHub-Login: jaki161
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/invidious-router/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/invidious-router/package.nix b/pkgs/by-name/in/invidious-router/package.nix
index 9c1685cd061f..112ca05a97c0 100644
--- a/pkgs/by-name/in/invidious-router/package.nix
+++ b/pkgs/by-name/in/invidious-router/package.nix
@@ -3,7 +3,7 @@
   buildGo122Module,
   fetchFromGitLab,
 }: let
-  version = "1.0";
+  version = "1.1";
 in
   buildGo122Module {
     pname = "invidious-router";
@@ -13,7 +13,7 @@ in
       owner = "gaincoder";
       repo = "invidious-router";
       rev = version;
-      hash = "sha256-6apw+UnhDSuPa9QB3S8b8Ej3NJTK+UCdbDjC2LkhLIg=";
+      hash = "sha256-t8KQqMPkBbVis1odDcSu+H0uvyvoFqCmtWoHqVRxmfc=";
     };
 
     vendorHash = "sha256-c03vYidm8SkoesRVQZdg/bCp9LIpdTmpXdfwInlHBKk=";
