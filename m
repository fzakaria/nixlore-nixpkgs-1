From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] beets-unstable: unstable-2024-03-16 -> 2.0.0-unstable-2024-05-25
Date: Sat, 08 Jun 2024 18:22:42 +0000
Message-ID: <318334.patch.5fb83c75ccd2@nixpkgs.nixlore.dev>
In-Reply-To: <318334@nixpkgs.nixlore.dev>
References: <318334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318334/commits/5fb83c75ccd2fd820257336bfac9f1c548e3d486
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to the correct format specified by pkgs/README.md
---
 pkgs/tools/audio/beets/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
index 833b071ba6e4..caa160cf1764 100644
--- a/pkgs/tools/audio/beets/default.nix
+++ b/pkgs/tools/audio/beets/default.nix
@@ -42,12 +42,12 @@ lib.makeExtensible (self: {
 
   beets-unstable = callPackage ./common.nix {
     inherit python3Packages;
-    version = "unstable-2024-03-16";
+    version = "2.0.0-unstable-2024-05-25";
     src = fetchFromGitHub {
       owner = "beetbox";
       repo = "beets";
-      rev = "b09806e0df8f01b9155017d3693764ae7beedcd5";
-      hash = "sha256-jE6nZLOEFufqclT6p1zK7dW+vt69q2ulaRsUldL7cSQ=";
+      rev = "2130404217684f22f36de00663428602b3f96d84";
+      hash = "sha256-trqF6YVBcv+i5H4Ez3PKnRQ6mV2Ly/cw3UJC7pl19og=";
     };
     extraPatches = [
       # Bash completion fix for Nix
