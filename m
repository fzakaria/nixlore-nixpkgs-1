From: "Andrew Shuttleworth Fowler" <ashuttleworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linecast: update description
Date: Fri, 11 Dec 2026 13:19:01 +0000
Message-ID: <600793.patch.48c7e4a73a7f@nixpkgs.nixlore.dev>
In-Reply-To: <600793@nixpkgs.nixlore.dev>
References: <600793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600793/commits/48c7e4a73a7f5e4dddd7d2f33a54ead47317b009
X-GitHub-Login: ashuttl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-fable-5-2)
---
 pkgs/by-name/li/linecast/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/linecast/package.nix b/pkgs/by-name/li/linecast/package.nix
index 16d1298682ca..52e29294945e 100644
--- a/pkgs/by-name/li/linecast/package.nix
+++ b/pkgs/by-name/li/linecast/package.nix
@@ -43,9 +43,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   meta = {
     mainProgram = "linecast";
-    description = "Weather, tides, the sun, the moon, and maps, in your terminal. The Old Farmer's Almanac meets Minitel";
+    description = "Weather, tides, the sun, the moon, maps, and a planetarium, in your terminal. The Old Farmer's Almanac meets Minitel";
     longDescription = ''
-      linecast turns free public data into six live, mouse-friendly terminal apps.
+      linecast turns free public data into seven live, mouse-friendly terminal apps.
       It is pure Python, has no dependencies on macOS or Linux (and just two on Windows),
       tries to match your terminal theme (on macOS and Linux), and needs no account or API key.
     '';
