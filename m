From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subgit: 3.3.17 -> 3.3.18
Date: Mon, 02 Dec 2024 12:48:23 +0000
Message-ID: <361073.patch.9e39e0b10636@nixpkgs.nixlore.dev>
In-Reply-To: <361073@nixpkgs.nixlore.dev>
References: <361073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361073/commits/9e39e0b106363be22af9425cb8d6f88ff38dea7a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/subgit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/subgit/package.nix b/pkgs/by-name/su/subgit/package.nix
index 308d1b80034e..3caaef9c61aa 100644
--- a/pkgs/by-name/su/subgit/package.nix
+++ b/pkgs/by-name/su/subgit/package.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "subgit";
-  version = "3.3.17";
+  version = "3.3.18";
 
   meta = {
     description = "Tool for a smooth, stress-free SVN to Git migration";
@@ -22,6 +22,6 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://subgit.com/download/subgit-${version}.zip";
-    sha256 = "sha256-u8YhaF4zOlDpEYd/0VUN8k4X8E1G4PB+UkJjBfQKkJY=";
+    sha256 = "sha256-u4lgbX62bhgv/419if+jykCVkuN5SJ4OBhqF2Nl9Qe4=";
   };
 }
