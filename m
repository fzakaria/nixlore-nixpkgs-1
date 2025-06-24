From: "Roeland van Houte" <roeland.vanhoute@shopify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Update promptfoo package from 0.79.0 to 0.115.1
Date: Tue, 24 Jun 2025 11:48:45 +0000
Message-ID: <419538.patch.3c8c006bb7d1@nixpkgs.nixlore.dev>
In-Reply-To: <419538@nixpkgs.nixlore.dev>
References: <419538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419538/commits/3c8c006bb7d1b8b0d79bd77131f71ab1bca2d635
X-GitHub-Login: roelandvh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was done by running `nix-shell -p nix-update` and then from inside that shell, running `nix-update promptfoo`.
---
 pkgs/by-name/pr/promptfoo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/promptfoo/package.nix b/pkgs/by-name/pr/promptfoo/package.nix
index 3dda7203bd4e..f21e40a19942 100644
--- a/pkgs/by-name/pr/promptfoo/package.nix
+++ b/pkgs/by-name/pr/promptfoo/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "promptfoo";
-  version = "0.79.0";
+  version = "0.115.1";
 
   src = fetchFromGitHub {
     owner = "promptfoo";
     repo = "promptfoo";
     rev = "${version}";
-    hash = "sha256-sMBgjxPzG3SJ7RS4oTtOq7hJ1MYaKW3/6FF8Pn5l89c=";
+    hash = "sha256-KGi5IV4R0WOvshTrVaVN3u0pO8as/A4/858JlFOdc0c=";
   };
 
-  npmDepsHash = "sha256-tnzeEFEc/BMN/VsoNHWJIWDOvupHfddqI6020Q4M0RM=";
+  npmDepsHash = "sha256-vkZx2c5vvjHM8kSLukL7YQwRLnwSdFLa+xKhn+ekuts=";
 
   dontNpmBuild = true;
 
