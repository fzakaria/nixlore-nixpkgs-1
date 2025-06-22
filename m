From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] libxmp: 4.6.1 -> 4.6.2
Date: Sun, 22 Jun 2025 16:30:23 +0000
Message-ID: <419035.patch.57169463a095@nixpkgs.nixlore.dev>
In-Reply-To: <419035@nixpkgs.nixlore.dev>
References: <419035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419035/commits/57169463a095f268f8d7aa2d60376a4ec7c4f276
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9e7bd41259627422209ab6ab43e9f1f8efaad4b7)
---
 pkgs/by-name/li/libxmp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libxmp/package.nix b/pkgs/by-name/li/libxmp/package.nix
index 5e23cb020685..d8b8ba0f3b40 100644
--- a/pkgs/by-name/li/libxmp/package.nix
+++ b/pkgs/by-name/li/libxmp/package.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libxmp";
-  version = "4.6.1";
+  version = "4.6.2";
 
   meta = with lib; {
     description = "Extended module player library";
@@ -22,6 +22,6 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://sourceforge/xmp/libxmp/${pname}-${version}.tar.gz";
-    sha256 = "sha256-r2Becsg7JKuvAyaTR+JOvD/AbNe0lWUqLGGcH1FLxcs=";
+    sha256 = "sha256-rKwXBb4sT7TS1w3AV1mFO6aqt0eoPeV2sIJ4TUb1pLk=";
   };
 }
