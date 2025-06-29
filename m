From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] master_me: 1.2.0 -> 1.3.0
Date: Sun, 29 Jun 2025 13:50:05 +0000
Message-ID: <420997.patch.aafe5d7829ac@nixpkgs.nixlore.dev>
In-Reply-To: <420997@nixpkgs.nixlore.dev>
References: <420997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420997/commits/aafe5d7829ac0e3a51f2cdb7c7d9ef6977ba3c70
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/master_me/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/master_me/package.nix b/pkgs/by-name/ma/master_me/package.nix
index 3f62b0f62d03..a12562ff8cab 100644
--- a/pkgs/by-name/ma/master_me/package.nix
+++ b/pkgs/by-name/ma/master_me/package.nix
@@ -11,14 +11,14 @@
 }:
 stdenv.mkDerivation rec {
   pname = "master_me";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "trummerschlunk";
     repo = "master_me";
     rev = version;
     fetchSubmodules = true;
-    hash = "sha256-FG3X1dOF9KRHHSnd5/zP+GrYCB2O0y+tnI5/l9tNhyE=";
+    hash = "sha256-PEa1EHgr3dcM2Kh0AHvy1knKkRo89D6J4h6qGFy1vVY=";
   };
 
   nativeBuildInputs = [ pkg-config ];
