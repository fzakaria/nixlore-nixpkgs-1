From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fittrackee: 0.9.4 -> 0.9.8
Date: Tue, 29 Apr 2025 10:56:31 +0000
Message-ID: <402797.patch.fcca62a4c4c7@nixpkgs.nixlore.dev>
In-Reply-To: <402797@nixpkgs.nixlore.dev>
References: <402797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402797/commits/fcca62a4c4c71af6f8f3b401b3dd724015c2816e
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SamR1/FitTrackee/compare/refs/tags/v0.9.4...v0.9.8

Changelog: https://github.com/SamR1/FitTrackee/blob/v0.9.8/CHANGELOG.md
---
 pkgs/by-name/fi/fittrackee/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/fittrackee/package.nix b/pkgs/by-name/fi/fittrackee/package.nix
index f9b3d6c86070..2010c21d5f88 100644
--- a/pkgs/by-name/fi/fittrackee/package.nix
+++ b/pkgs/by-name/fi/fittrackee/package.nix
@@ -8,14 +8,14 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "fittrackee";
-  version = "0.9.4";
+  version = "0.9.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SamR1";
     repo = "FitTrackee";
     tag = "v${version}";
-    hash = "sha256-01lkPboF4KaCPnZHYVXUdIhXpJYGwcRPubnbjMm3mLY=";
+    hash = "sha256-WwyDDH/ucXyYF0uCaDPdb32Fof+UlM9eBNk11cyhH90=";
   };
 
   build-system = [
