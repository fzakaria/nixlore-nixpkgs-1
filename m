From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alembic: 1.8.12 -> 1.8.13
Date: Sat, 12 Dec 2026 04:34:44 +0000
Message-ID: <601162.patch.056f08286d73@nixpkgs.nixlore.dev>
In-Reply-To: <601162@nixpkgs.nixlore.dev>
References: <601162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601162/commits/056f08286d73cafc9c742e9769b105f31f0ef74b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alembic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alembic/package.nix b/pkgs/by-name/al/alembic/package.nix
index c4485cac32a7..e4f082d189b8 100644
--- a/pkgs/by-name/al/alembic/package.nix
+++ b/pkgs/by-name/al/alembic/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "alembic";
-  version = "1.8.12";
+  version = "1.8.13";
 
   src = fetchFromGitHub {
     owner = "alembic";
     repo = "alembic";
     tag = finalAttrs.version;
-    hash = "sha256-cH/hfGnl037Q2kWzGz68RZW9MOqU/M2I+/osyyGlN/s=";
+    hash = "sha256-sKn/DT+zwBPV/g3xckl1yx3DOjv2GHLXcB7DGJi+xE8=";
   };
 
   # note: out is unused (but required for outputDoc anyway)
