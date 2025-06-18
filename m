From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svg-text-to-path: 2.0.4 -> 2.0.5
Date: Wed, 18 Jun 2025 20:26:17 +0000
Message-ID: <417948.patch.e661a58c75af@nixpkgs.nixlore.dev>
In-Reply-To: <417948@nixpkgs.nixlore.dev>
References: <417948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417948/commits/e661a58c75afdca951cba9aa1ba91c8e3ee2bb74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svg-text-to-path/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sv/svg-text-to-path/package.nix b/pkgs/by-name/sv/svg-text-to-path/package.nix
index 3955b0cccdf8..bbccd111fc23 100644
--- a/pkgs/by-name/sv/svg-text-to-path/package.nix
+++ b/pkgs/by-name/sv/svg-text-to-path/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "svg-text-to-path";
-  version = "2.0.4";
+  version = "2.0.5";
 
   src = fetchFromGitHub {
     owner = "paulzi";
     repo = "svg-text-to-path";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1LW4jYRawP+BM1UtFJiTdcWVnFsEtRdVMlpZgbpZZ8Q=";
+    hash = "sha256-ArAv/8JLQKdM3Lqdyx8XETPq3b6QcDwpwonpgoGlp9E=";
   };
 
-  npmDepsHash = "sha256-HBV002dwyWwb9dBBpQY4FFZ/U0lfrXNEmNz4Aa0gRKw=";
+  npmDepsHash = "sha256-hY8YrhvMlvcnLCVolhnnZHHq81fsOHyDgHlhyWeTEL0=";
   npmPackFlags = [ "--ignore-scripts" ];
   dontNpmBuild = true;
 
