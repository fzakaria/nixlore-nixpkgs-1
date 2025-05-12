From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clazy: 1.13 -> 1.14
Date: Mon, 12 May 2025 16:26:47 +0000
Message-ID: <406494.patch.db170a9c623d@nixpkgs.nixlore.dev>
In-Reply-To: <406494@nixpkgs.nixlore.dev>
References: <406494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406494/commits/db170a9c623dc81a7fe38c10ad2f23c18f0e74bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/clazy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/clazy/default.nix b/pkgs/development/tools/analysis/clazy/default.nix
index 6b355d4493b0..cf1997015ec4 100644
--- a/pkgs/development/tools/analysis/clazy/default.nix
+++ b/pkgs/development/tools/analysis/clazy/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clazy";
-  version = "1.13";
+  version = "1.14";
 
   src = fetchFromGitHub {
     owner = "KDE";
     repo = "clazy";
     tag = finalAttrs.version;
-    hash = "sha256-cNckRQ3+9HjJ1xYIDkosEP7K66+G0J3K9wt4OWLokLs=";
+    hash = "sha256-t1j/MrKD8ocmhbFtWz6BJUbPSCSWjlRmuYnsPhHWgAM=";
   };
 
   buildInputs = [
