From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fsmon: 1.8.6 -> 1.8.8
Date: Tue, 06 May 2025 20:10:36 +0000
Message-ID: <404736.patch.0be588e1fa95@nixpkgs.nixlore.dev>
In-Reply-To: <404736@nixpkgs.nixlore.dev>
References: <404736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404736/commits/0be588e1fa95f126e17e8cf0b4e525ac8c1696d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fsmon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fs/fsmon/package.nix b/pkgs/by-name/fs/fsmon/package.nix
index 7667bfdd0c63..a7f8c0683103 100644
--- a/pkgs/by-name/fs/fsmon/package.nix
+++ b/pkgs/by-name/fs/fsmon/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "fsmon";
-  version = "1.8.6";
+  version = "1.8.8";
 
   src = fetchFromGitHub {
     owner = "nowsecure";
     repo = "fsmon";
     tag = version;
-    hash = "sha256-m0Bu1lT3KH4ytkpEakI7fvRHV1kmgaXS71+wmNGmEl8=";
+    hash = "sha256-WxOPNc939qwrdDNC3v3pmcltd8MnM8Gsu8t6VR/ZWYY=";
   };
 
   installPhase = ''
