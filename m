From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] djhtml: 3.0.7 -> 3.0.8
Date: Sat, 24 May 2025 20:31:07 +0000
Message-ID: <410619.patch.ac3474fc9227@nixpkgs.nixlore.dev>
In-Reply-To: <410619@nixpkgs.nixlore.dev>
References: <410619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410619/commits/ac3474fc9227217ed521c2bcaa1f777540ee4943
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/djhtml/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/djhtml/default.nix b/pkgs/development/tools/djhtml/default.nix
index c50b5c0f3f54..dc94350fdb2b 100644
--- a/pkgs/development/tools/djhtml/default.nix
+++ b/pkgs/development/tools/djhtml/default.nix
@@ -6,14 +6,14 @@
 }:
 buildPythonApplication rec {
   pname = "djhtml";
-  version = "3.0.7";
+  version = "3.0.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rtts";
     repo = "djhtml";
     tag = version;
-    hash = "sha256-W93J3UFUrCqT718zoGcu96ORYFt0NLyYP7iVWbr8FYo=";
+    hash = "sha256-1bopV6mjwjXdoIN9i3An4NvSpeGcVlQ24nLLjP/UfQU=";
   };
 
   build-system = [ setuptools ];
@@ -23,7 +23,7 @@ buildPythonApplication rec {
   meta = with lib; {
     homepage = "https://github.com/rtts/djhtml";
     description = "Django/Jinja template indenter";
-    changelog = "https://github.com/rtts/djhtml/releases/tag/${version}";
+    changelog = "https://github.com/rtts/djhtml/releases/tag/${src.tag}";
     license = licenses.gpl3Plus;
     maintainers = [ ];
     mainProgram = "djhtml";
