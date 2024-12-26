From: "rein" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] Update pkgs/development/python-modules/miniforge/default.nix
Date: Thu, 26 Dec 2024 17:08:30 +0000
Message-ID: <368381.patch.26595d8ce03b@nixpkgs.nixlore.dev>
In-Reply-To: <368381@nixpkgs.nixlore.dev>
References: <368381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368381/commits/26595d8ce03b74a5f992e416adbd36794f4bd823
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/development/python-modules/miniforge/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/miniforge/default.nix b/pkgs/development/python-modules/miniforge/default.nix
index ce2f6fb777c6..0b149d35996f 100644
--- a/pkgs/development/python-modules/miniforge/default.nix
+++ b/pkgs/development/python-modules/miniforge/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    description = "A conda-forge distribution with mamba 1.5.11";
+    description = "Conda-forge distribution with mamba";
     homepage = "https://github.com/conda-forge/miniforge";
     license = licenses.bsd3;
     platforms = platforms.unix;
