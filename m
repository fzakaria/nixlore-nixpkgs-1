From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] floorp: 11.15.0 -> 11.16.0
Date: Tue, 20 Aug 2024 20:38:55 +0000
Message-ID: <336155.patch.4be97a3bc6d6@nixpkgs.nixlore.dev>
In-Reply-To: <336155@nixpkgs.nixlore.dev>
References: <336155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336155/commits/4be97a3bc6d6444e0eaeb0a46081994168495c4e
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://blog.ablaze.one/4415/2024-08-00/
Git changelog: https://github.com/Floorp-Projects/Floorp/compare/v11.15.0...v11.16.0

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
(cherry picked from commit d5f5a05d7e9efbc925d29d8ac330a4ead05739b6)
---
 pkgs/applications/networking/browsers/floorp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/floorp/default.nix b/pkgs/applications/networking/browsers/floorp/default.nix
index 2f1d035876cb..b29d1717905b 100644
--- a/pkgs/applications/networking/browsers/floorp/default.nix
+++ b/pkgs/applications/networking/browsers/floorp/default.nix
@@ -8,7 +8,7 @@
 
 ((buildMozillaMach rec {
   pname = "floorp";
-  packageVersion = "11.15.0";
+  packageVersion = "11.16.0";
   applicationName = "Floorp";
   binaryName = "floorp";
   branding = "browser/branding/official";
@@ -16,14 +16,14 @@
   allowAddonSideload = true;
 
   # Must match the contents of `browser/config/version.txt` in the source tree
-  version = "115.13.0";
+  version = "115.15.0";
 
   src = fetchFromGitHub {
     owner = "Floorp-Projects";
     repo = "Floorp";
     fetchSubmodules = true;
     rev = "v${packageVersion}";
-    hash = "sha256-LRuts3O3Rj5e6rT9gKTTwAIsY0oSziuiZ3rzE7wHa7o=";
+    hash = "sha256-bmB88EIc5S/EYZXiQ5Dc+LjcGB4dlwKRBBV0T0ln88E=";
   };
 
   extraConfigureFlags = [
