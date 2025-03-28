From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] floorp: 11.24.0 -> 11.25.0
Date: Fri, 28 Mar 2025 19:58:56 +0000
Message-ID: <394094.patch.c9d0e61d4690@nixpkgs.nixlore.dev>
In-Reply-To: <394094@nixpkgs.nixlore.dev>
References: <394094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394094/commits/c9d0e61d4690e1c27d664c42439f6b5b27757a38
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security release.
Release notes: https://blog.ablaze.one/4715/2025-03-20/
Git changelog: https://github.com/Floorp-Projects/Floorp/compare/v11.24.0...v11.25.0

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
(cherry picked from commit f4df21bc55df9b6dfe474c64ff5e9b283b3b0c00)
---
 pkgs/applications/networking/browsers/floorp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/floorp/default.nix b/pkgs/applications/networking/browsers/floorp/default.nix
index a2168c443641..17686442e590 100644
--- a/pkgs/applications/networking/browsers/floorp/default.nix
+++ b/pkgs/applications/networking/browsers/floorp/default.nix
@@ -9,7 +9,7 @@
 (
   (buildMozillaMach rec {
     pname = "floorp";
-    packageVersion = "11.24.0";
+    packageVersion = "11.25.0";
     applicationName = "Floorp";
     binaryName = "floorp";
     branding = "browser/branding/official";
@@ -24,7 +24,7 @@
       repo = "Floorp";
       fetchSubmodules = true;
       rev = "v${packageVersion}";
-      hash = "sha256-3Y34HUtxEqcEr2DC2frOdbCiq59oWcDLIFABl+N5K+Q=";
+      hash = "sha256-zY0JklGWsulZXj45/yKJpJypGSA5qwH/zo8F52gp2nE=";
     };
 
     extraConfigureFlags = [
