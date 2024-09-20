From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nrfutil: 7.11.1 -> 7.13.0
Date: Fri, 20 Sep 2024 10:17:00 +0000
Message-ID: <343227.patch.19635fef8f61@nixpkgs.nixlore.dev>
In-Reply-To: <343227@nixpkgs.nixlore.dev>
References: <343227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343227/commits/19635fef8f61273320a5f1528c4a4006b120a88e
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nr/nrfutil/source.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nr/nrfutil/source.nix b/pkgs/by-name/nr/nrfutil/source.nix
index f768ac96bb88..6d48b7274120 100644
--- a/pkgs/by-name/nr/nrfutil/source.nix
+++ b/pkgs/by-name/nr/nrfutil/source.nix
@@ -1,15 +1,15 @@
 {
-  version = "7.11.1";
+  version = "7.13.0";
   x86_64-linux = {
     name = "x86_64-unknown-linux-gnu";
-    hash = "sha256-faF/iA07wWiAuxeqEZciIYlnoWe4LKCtDxD0BwIyeYw=";
+    hash = "sha256-R3OF/340xEab+0zamfwvejY16fjy/3TrzMvQaBlVxHw=";
   };
   x86_64-darwin = {
     name = "x86_64-apple-darwin";
-    hash = "sha256-EImYXMIvxPgzaGuAOWi4O6mG5S1awdGSX0HQgT1iHaI=";
+    hash = "sha256-cnZkVkTbQ/+ciITPEx2vxxZchCC54T0JOApB4HKp8e0=";
   };
   aarch64-darwin = {
     name = "aarch64-apple-darwin";
-    hash = "sha256-jgigeJRHH/c761wYGMHhtRHE59ms7obZPxiH5pKeoeQ=";
+    hash = "sha256-5VxDQ25tW+qTXHwkltpaAm4AnQvA18qGMaflYQzE2pQ=";
   };
 }
