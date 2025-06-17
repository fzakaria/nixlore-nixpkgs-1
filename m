From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] element-desktop: 1.11.103 -> 1.11.104
Date: Tue, 17 Jun 2025 16:57:17 +0000
Message-ID: <417610.patch.99d8933424f9@nixpkgs.nixlore.dev>
In-Reply-To: <417610@nixpkgs.nixlore.dev>
References: <417610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417610/commits/99d8933424f9e72feb46de8fa3ce859070f8ec4e
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/element-hq/element-desktop/releases/tag/v1.11.104
Full changelog: https://github.com/element-hq/element-desktop/compare/v1.11.103...v1.11.104
---
 pkgs/by-name/el/element-desktop/element-desktop-pin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/el/element-desktop/element-desktop-pin.nix b/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
index a4d2d573ccc1..d32c69e661d8 100644
--- a/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
+++ b/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
@@ -1,7 +1,7 @@
 {
-  "version" = "1.11.103";
+  "version" = "1.11.104";
   "hashes" = {
-    "desktopSrcHash" = "sha256-GKuIwoco8O9EjXrE7jGdfTDfWTyhozDtzrJFVH+uvaQ=";
-    "desktopYarnHash" = "sha256-/Gy/sYk8EBWU07zXwPl0zsDW5ADRq1j5PH4lPFe8dxk=";
+    "desktopSrcHash" = "sha256-y2lPa7Qj+y4XtfvGtJ8mJZ343syDquTqjkqeuqCUMYU=";
+    "desktopYarnHash" = "sha256-L1Yha0o4T5HefoWdRcfqMB/gOPEoQoY4iSED1zWK40g=";
   };
 }
