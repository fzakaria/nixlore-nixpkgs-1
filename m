From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] applgrid: move to pkgs/by-name, drop unneeded Cocoa input
Date: Mon, 24 Mar 2025 22:20:53 +0000
Message-ID: <392892.patch.f6dc8d6b1b82@nixpkgs.nixlore.dev>
In-Reply-To: <392892@nixpkgs.nixlore.dev>
References: <392892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392892/commits/f6dc8d6b1b829c6c5a5724634a15db3759ea4795
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/applgrid/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/applgrid/package.nix b/pkgs/by-name/ap/applgrid/package.nix
index 8c53c52e7cd5..54ea06eb8e29 100644
--- a/pkgs/by-name/ap/applgrid/package.nix
+++ b/pkgs/by-name/ap/applgrid/package.nix
@@ -28,9 +28,7 @@ stdenv.mkDerivation rec {
     zlib
   ];
 
-  patches = [
-    ./bad_code.patch
-  ];
+  patches = [ ./bad_code.patch ];
 
   preConfigure =
     ''
