From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] coreboot-utils: 24.05 -> 24.08
Date: Sun, 01 Sep 2024 14:25:36 +0000
Message-ID: <338819.patch.9bd6b9c0e9a4@nixpkgs.nixlore.dev>
In-Reply-To: <338819@nixpkgs.nixlore.dev>
References: <338819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338819/commits/9bd6b9c0e9a41cdde3203a1c37bb1dd530339cee
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/coreboot-utils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/coreboot-utils/default.nix b/pkgs/tools/misc/coreboot-utils/default.nix
index 69be5edc3f64..f9e9b3607873 100644
--- a/pkgs/tools/misc/coreboot-utils/default.nix
+++ b/pkgs/tools/misc/coreboot-utils/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchgit, pkg-config, zlib, pciutils, openssl, coreutils, acpica-tools, makeWrapper, gnugrep, gnused, file, buildEnv }:
 
 let
-  version = "24.05";
+  version = "24.08";
 
   commonMeta = {
     description = "Various coreboot-related tools";
@@ -17,7 +17,7 @@ let
     src = fetchgit {
       url = "https://review.coreboot.org/coreboot";
       rev = version;
-      hash = "sha256-Fq3tZje6QoMskxqWd61OstgI9Sj25yijf8S3LiTJuYc=";
+      hash = "sha256-BwuoBuWKHTnSwV8ubm5NqcddgxP5OMXuTl3zmwwKEsg=";
     };
 
     enableParallelBuilding = true;
