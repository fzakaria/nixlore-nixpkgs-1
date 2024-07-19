From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trrntzip: 1.1 -> 1.3
Date: Fri, 19 Jul 2024 04:26:17 +0000
Message-ID: <328345.patch.3b37e6cecd63@nixpkgs.nixlore.dev>
In-Reply-To: <328345@nixpkgs.nixlore.dev>
References: <328345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328345/commits/3b37e6cecd635f6fa8e6d5b0e56a564d1d91075c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trrntzip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/trrntzip/package.nix b/pkgs/by-name/tr/trrntzip/package.nix
index 89018ea649af..baa671ce217c 100644
--- a/pkgs/by-name/tr/trrntzip/package.nix
+++ b/pkgs/by-name/tr/trrntzip/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "trrntzip";
-  version = "1.1";
+  version = "1.3";
 
   src = fetchFromGitHub {
     owner = "0-wiz-0";
     repo = "trrntzip";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-7BrTJCQH9x9cNqm7tGOLxQlbTmlxs5S2hAD4ZWIady8=";
+    hash = "sha256-whxPqXT6w91jWv9aoTE4ITbjqohgwytzA0HN7WXKcTA=";
   };
 
   nativeBuildInputs = [ cmake ];
