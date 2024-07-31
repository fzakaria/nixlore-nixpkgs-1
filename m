From: "MikeHorn-git" <123373126+MikeHorn-git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] Update pkgs/tools/security/analyzeMFT/default.nix
Date: Wed, 31 Jul 2024 15:40:29 +0000
Message-ID: <331325.patch.7734552579fe@nixpkgs.nixlore.dev>
In-Reply-To: <331325@nixpkgs.nixlore.dev>
References: <331325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331325/commits/7734552579fe23056f89e9bbdcd4c2f828e68623
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: d-brasher <175485311+d-brasher@users.noreply.github.com>
---
 pkgs/tools/security/analyzeMFT/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/analyzeMFT/default.nix b/pkgs/tools/security/analyzeMFT/default.nix
index f31cfc80e23c..70ff08f8bb58 100644
--- a/pkgs/tools/security/analyzeMFT/default.nix
+++ b/pkgs/tools/security/analyzeMFT/default.nix
@@ -20,7 +20,7 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/rowingdude/analyzeMFT";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ MikeHorn-git ];
+    maintainers = with lib.maintainers; [ mikehorn ];
     mainProgram = "analyzeMFT";
   };
 }
