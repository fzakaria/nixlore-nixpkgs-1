From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iaito: 5.9.4 -> 5.9.6
Date: Mon, 11 Nov 2024 08:00:06 +0000
Message-ID: <355154.patch.f4cefdbd285f@nixpkgs.nixlore.dev>
In-Reply-To: <355154@nixpkgs.nixlore.dev>
References: <355154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355154/commits/f4cefdbd285f7a74ef0c31cb5a6125f53f1dfe3b
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/radareorg/iaito/releases/tag/5.9.6
https://github.com/radareorg/iaito/compare/5.9.4...5.9.6
---
 pkgs/tools/security/iaito/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/iaito/default.nix b/pkgs/tools/security/iaito/default.nix
index 2775135c02b2..0367e767abc6 100644
--- a/pkgs/tools/security/iaito/default.nix
+++ b/pkgs/tools/security/iaito/default.nix
@@ -13,13 +13,13 @@
 
 let
   pname = "iaito";
-  version = "5.9.4";
+  version = "5.9.6";
 
   main_src = fetchFromGitHub rec {
     owner = "radareorg";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-o+DeHifhixWwFX6V/sDXou46rrz5qeQ1Ky8UaAVyDPM=";
+    hash = "sha256-rkL7qH1BLXw3eXdCoVuan2C6k05pE5LOIOTbIEtfUbE=";
     name = repo;
   };
 
