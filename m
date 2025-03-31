From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] afflib: 3.7.20 -> 3.7.21
Date: Mon, 31 Mar 2025 06:47:53 +0000
Message-ID: <394818.patch.087872a16e04@nixpkgs.nixlore.dev>
In-Reply-To: <394818@nixpkgs.nixlore.dev>
References: <394818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394818/commits/087872a16e04536b55ca2edbca0a239d0b7a8f11
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/af/afflib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/af/afflib/package.nix b/pkgs/by-name/af/afflib/package.nix
index 2457279e6b58..2193411b6a63 100644
--- a/pkgs/by-name/af/afflib/package.nix
+++ b/pkgs/by-name/af/afflib/package.nix
@@ -13,14 +13,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "3.7.20";
+  version = "3.7.21";
   pname = "afflib";
 
   src = fetchFromGitHub {
     owner = "sshock";
     repo = "AFFLIBv3";
     rev = "v${version}";
-    sha256 = "sha256-xkqBfTftzn+rgeuoaKfHP7vQmy4VZuaCq8VFlfZTUE4=";
+    sha256 = "sha256-CBDkeUzHnRBkLUYl0JuQcVnQWap0l7dAca1deZVoNDM=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
