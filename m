From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powerstat: 0.04.04 -> 0.04.05
Date: Wed, 07 May 2025 13:14:31 +0000
Message-ID: <404921.patch.d71e6d40b1ee@nixpkgs.nixlore.dev>
In-Reply-To: <404921@nixpkgs.nixlore.dev>
References: <404921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404921/commits/d71e6d40b1ee72573296cf5145355729c6e3b00b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/powerstat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/powerstat/package.nix b/pkgs/by-name/po/powerstat/package.nix
index 8211ec02bb45..33c67eec967c 100644
--- a/pkgs/by-name/po/powerstat/package.nix
+++ b/pkgs/by-name/po/powerstat/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "powerstat";
-  version = "0.04.04";
+  version = "0.04.05";
 
   src = fetchFromGitHub {
     owner = "ColinIanKing";
     repo = "powerstat";
     rev = "V${version}";
-    hash = "sha256-M0DgY70EDGPOyLHVTEgLFJ1k9qoi2hgVV0WryIJeGOI=";
+    hash = "sha256-KR+Nzm9uRISNuqqnlTwfQP1jvSK4lAy//zdn7M8HPLk=";
   };
 
   installFlags = [
