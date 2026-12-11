From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lilypond-unstable: 2.27.5 -> 2.27.6
Date: Fri, 11 Dec 2026 20:23:29 +0000
Message-ID: <601009.patch.e35f3db6439c@nixpkgs.nixlore.dev>
In-Reply-To: <601009@nixpkgs.nixlore.dev>
References: <601009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601009/commits/e35f3db6439cd11b0aa79cb740bbd49deac3e264
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lilypond-unstable/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lilypond-unstable/package.nix b/pkgs/by-name/li/lilypond-unstable/package.nix
index 36a1b7cd47e8..b00012c13ce8 100644
--- a/pkgs/by-name/li/lilypond-unstable/package.nix
+++ b/pkgs/by-name/li/lilypond-unstable/package.nix
@@ -7,11 +7,11 @@
 
 lilypond.overrideAttrs (
   finalAttrs: prevAttrs: {
-    version = "2.27.5";
+    version = "2.27.6";
 
     src = fetchzip {
       url = "https://lilypond.org/download/sources/v${lib.versions.majorMinor finalAttrs.version}/lilypond-${finalAttrs.version}.tar.gz";
-      hash = "sha256-yA43ToU4zI8nnasZs7Jl6M325IYlEhklUs1rBjYCqCA=";
+      hash = "sha256-00z4cIolNzgm8kiam8GVl+Bb267yuLF0bRDs/pOPXtA=";
     };
 
     patches = [ ];
