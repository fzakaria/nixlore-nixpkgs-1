From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] magic-enum: 0.9.6 -> 0.9.7
Date: Thu, 14 Nov 2024 11:50:10 +0000
Message-ID: <355892.patch.86f0f82c97a9@nixpkgs.nixlore.dev>
In-Reply-To: <355892@nixpkgs.nixlore.dev>
References: <355892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355892/commits/86f0f82c97a9346bf5d5ec747ec1281e0d5384db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magic-enum/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/magic-enum/package.nix b/pkgs/by-name/ma/magic-enum/package.nix
index 93bcb8a624d8..9ce8fdae1284 100644
--- a/pkgs/by-name/ma/magic-enum/package.nix
+++ b/pkgs/by-name/ma/magic-enum/package.nix
@@ -3,17 +3,16 @@
 , stdenv
 , cmake
 , nix-update-script
-, testers
 }:
 stdenv.mkDerivation rec{
   pname = "magic-enum";
-  version = "0.9.6";
+  version = "0.9.7";
 
   src = fetchFromGitHub {
     owner = "Neargye";
     repo = "magic_enum";
     rev = "refs/tags/v${version}";
-    hash = "sha256-1pO9FWd0InXqg8+lwRF3YNFTAeVLjqoI9v15LjWxnZY=";
+    hash = "sha256-P6fl/dcGOSE1lTJwZlimbvsTPelHwdQdZr18H4Zji20=";
   };
 
   nativeBuildInputs = [ cmake ];
