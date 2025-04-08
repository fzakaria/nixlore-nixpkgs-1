From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] satellite: 0.9.0 -> 0.9.1
Date: Tue, 08 Apr 2025 12:03:30 +0000
Message-ID: <397071.patch.64d533399cac@nixpkgs.nixlore.dev>
In-Reply-To: <397071@nixpkgs.nixlore.dev>
References: <397071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397071/commits/64d533399cacaf37ffa02deb19b0673f443a089f
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/tpikonen/satellite/releases/tag/0.9.1
---
 pkgs/by-name/sa/satellite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/satellite/package.nix b/pkgs/by-name/sa/satellite/package.nix
index 178e11aa8af4..ace84e0a9681 100644
--- a/pkgs/by-name/sa/satellite/package.nix
+++ b/pkgs/by-name/sa/satellite/package.nix
@@ -11,7 +11,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "satellite";
-  version = "0.9.0";
+  version = "0.9.1";
 
   pyproject = true;
 
@@ -20,7 +20,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "tpikonen";
     repo = "satellite";
     tag = version;
-    hash = "sha256-w0ZpH1joFoV7W7PH74//LGLUJQLCpAGcC6GlyTbdsTE=";
+    hash = "sha256-E/OKdVB+JDP/01ydEgA/B6+GMiVYB4jlPI70TW8HBDU=";
   };
 
   nativeBuildInputs = [
