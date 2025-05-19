From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agdaPackages.cubical: 0.7 -> 0.8
Date: Mon, 19 May 2025 16:02:17 +0000
Message-ID: <408769.patch.e84598116e49@nixpkgs.nixlore.dev>
In-Reply-To: <408769@nixpkgs.nixlore.dev>
References: <408769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408769/commits/e84598116e49651c1be6836fab2a38511ace723d
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/agda/cubical/releases/tag/v0.8
---
 pkgs/development/libraries/agda/cubical/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/agda/cubical/default.nix b/pkgs/development/libraries/agda/cubical/default.nix
index 8d33b36c55ed..32cf1063383b 100644
--- a/pkgs/development/libraries/agda/cubical/default.nix
+++ b/pkgs/development/libraries/agda/cubical/default.nix
@@ -7,13 +7,13 @@
 
 mkDerivation rec {
   pname = "cubical";
-  version = "0.7";
+  version = "0.8";
 
   src = fetchFromGitHub {
     repo = pname;
     owner = "agda";
     rev = "v${version}";
-    hash = "sha256-oLpKRWfQqb6CIscC2XM0ia9HJ8edJFHoPeql3kfvyrA=";
+    hash = "sha256-KwwN2g2naEo4/rKTz2L/0Guh5LxymEYP53XQzJ6eMjM=";
   };
 
   # The cubical library has several `Everything.agda` files, which are
