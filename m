From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libserdes: 7.6.1 -> 7.5.5
Date: Wed, 10 Jul 2024 06:05:16 +0000
Message-ID: <326033.patch.bf2efc84f4b4@nixpkgs.nixlore.dev>
In-Reply-To: <326033@nixpkgs.nixlore.dev>
References: <326033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326033/commits/bf2efc84f4b48e89b19082af28d129d49e454465
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libserdes/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libserdes/default.nix b/pkgs/development/libraries/libserdes/default.nix
index 11d10ff64d7c..a90b5d01d6f5 100644
--- a/pkgs/development/libraries/libserdes/default.nix
+++ b/pkgs/development/libraries/libserdes/default.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libserdes";
-  version = "7.6.1";
+  version = "7.5.5";
 
   src = fetchFromGitHub {
     owner = "confluentinc";
