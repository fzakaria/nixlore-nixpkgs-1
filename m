From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ngspice: enable OSDI support
Date: Wed, 30 Oct 2024 13:59:30 +0000
Message-ID: <352381.patch.b515f80a1625@nixpkgs.nixlore.dev>
In-Reply-To: <352381@nixpkgs.nixlore.dev>
References: <352381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352381/commits/b515f80a162549a963b299cd7364064fb95b33ee
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libngspice/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/libngspice/default.nix b/pkgs/development/libraries/libngspice/default.nix
index 0270050cd001..1a31f88a6e9e 100644
--- a/pkgs/development/libraries/libngspice/default.nix
+++ b/pkgs/development/libraries/libngspice/default.nix
@@ -40,6 +40,7 @@ stdenv.mkDerivation rec {
   ] ++ [
     "--enable-xspice"
     "--enable-cider"
+    "--enable-osdi"
   ];
 
   enableParallelBuilding = true;
