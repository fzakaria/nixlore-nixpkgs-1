From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvc: 1.3 -> 1.5-test
Date: Sun, 04 Feb 2024 19:18:12 +0000
Message-ID: <286347.patch.b5f5f5fa4638@nixpkgs.nixlore.dev>
In-Reply-To: <286347@nixpkgs.nixlore.dev>
References: <286347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286347/commits/b5f5f5fa46383888739e9b39f1dbea0fce14abf4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mpvc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/mpvc/default.nix b/pkgs/applications/misc/mpvc/default.nix
index 58f6962f4c3a..5eebd0377e65 100644
--- a/pkgs/applications/misc/mpvc/default.nix
+++ b/pkgs/applications/misc/mpvc/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "mpvc";
-  version = "1.3";
+  version = "1.5-test";
 
   src = fetchFromGitHub {
     owner = "lwilletts";
     repo = "mpvc";
     rev = version;
-    sha256 = "sha256-wPETEG0BtNBEj3ZyP70byLzIP+NMUKbnjQ+kdvrvK3s=";
+    sha256 = "sha256-kodHy9DV/bih3Fpy0H64m30/+TdvQ26cxyWJizG1cL0=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
