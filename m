From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.qt6gtk2: 0.5-unstable-2025-03-04 -> 0.4-unstable-2025-05-11
Date: Wed, 21 May 2025 08:03:16 +0000
Message-ID: <409324.patch.30594e0a4b79@nixpkgs.nixlore.dev>
In-Reply-To: <409324@nixpkgs.nixlore.dev>
References: <409324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409324/commits/30594e0a4b79ae88227b9782c527ce7fa300ec99
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/qt6gtk2/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/qt6gtk2/default.nix b/pkgs/tools/misc/qt6gtk2/default.nix
index 9090cd33f5dc..6aec3673d423 100644
--- a/pkgs/tools/misc/qt6gtk2/default.nix
+++ b/pkgs/tools/misc/qt6gtk2/default.nix
@@ -11,14 +11,14 @@
 
 stdenv.mkDerivation {
   pname = "qt6gtk2";
-  version = "0.5-unstable-2025-03-04";
+  version = "0.4-unstable-2025-05-11";
 
   src = fetchFromGitLab {
     domain = "opencode.net";
     owner = "trialuser";
     repo = "qt6gtk2";
-    rev = "d7c14bec2c7a3d2a37cde60ec059fc0ed4efee67";
-    hash = "sha256-6xD0lBiGWC3PXFyM2JW16/sDwicw4kWSCnjnNwUT4PI=";
+    rev = "a95d620193bfc3a2d5e17c3d1c883849182f77b8";
+    hash = "sha256-gcCujWImw7WOnz7QI4h4ye/v5EZWVIq5eFLYoOxYoog=";
   };
 
   buildInputs = [
