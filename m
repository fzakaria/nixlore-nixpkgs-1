From: "Filip Czaplicki" <github@starsep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gol: 0.2.1 -> 1.0.2
Date: Sun, 06 Apr 2025 17:08:37 +0000
Message-ID: <396599.patch.eb07c868af6f@nixpkgs.nixlore.dev>
In-Reply-To: <396599@nixpkgs.nixlore.dev>
References: <396599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396599/commits/eb07c868af6f27e43ffcef2ea883283cd19c0eba
X-GitHub-Login: starsep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gol/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gol/package.nix b/pkgs/by-name/go/gol/package.nix
index 2ce3bfd8e370..b71f97318f8d 100644
--- a/pkgs/by-name/go/gol/package.nix
+++ b/pkgs/by-name/go/gol/package.nix
@@ -8,16 +8,16 @@
 
 maven.buildMavenPackage rec {
   pname = "gol";
-  version = "0.2.1";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "clarisma";
     repo = "gol-tool";
     tag = version;
-    hash = "sha256-jAkBFrtdVsK67n8Oo+/MGPL/JKRsu/6tbqy711exlwo=";
+    hash = "sha256-roFtoSpNByNVGkl7ESt5O6b4voVzX8Nbow1dI6Sqgss";
   };
 
-  mvnHash = "sha256-GCyTk/Lmh41qpCeex/qrN7cgPoNCsmmOKeBYllbtTZk";
+  mvnHash = "sha256-lKmoftSkyyb/pIthrsJaZ3p9l5V5K3FdK6sOBoZyhe8";
   mvnParameters = "compile assembly:single -Dmaven.test.skip=true";
 
   nativeBuildInputs = [ makeWrapper ];
