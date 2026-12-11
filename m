From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wezterm: 0-unstable-2026-11-29 -> 0-unstable-2026-12-10
Date: Fri, 11 Dec 2026 21:35:23 +0000
Message-ID: <601031.patch.d018d873ef6c@nixpkgs.nixlore.dev>
In-Reply-To: <601031@nixpkgs.nixlore.dev>
References: <601031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601031/commits/d018d873ef6c0135a4ffbc0c13fc213651760c37
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wezterm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
index 455f633d43ba..c59ebf3c1d42 100644
--- a/pkgs/by-name/we/wezterm/package.nix
+++ b/pkgs/by-name/we/wezterm/package.nix
@@ -33,14 +33,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wezterm";
-  version = "0-unstable-2026-11-29";
+  version = "0-unstable-2026-12-10";
 
   src = fetchFromGitHub {
     owner = "wezterm";
     repo = "wezterm";
-    rev = "b65608c35ff43c8cc746945b48f1f6d96472e116";
+    rev = "01821526971234923bc13a67bb3296556b56260f";
     fetchSubmodules = true;
-    hash = "sha256-gqYb6YzQ2v9q0HoiRk7Oz7dBGwox3LdKCdZz1CGrq6g=";
+    hash = "sha256-l+Hlq02ut9G3vs2cVncDLbFSPFcXhiBMMQoz3u6Yrbo=";
   };
 
   postPatch = ''
