From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ngspice: enable OSDI support
Date: Sat, 02 Nov 2024 20:47:55 +0000
Message-ID: <353213.patch.1caaa13cb45c@nixpkgs.nixlore.dev>
In-Reply-To: <353213@nixpkgs.nixlore.dev>
References: <353213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353213/commits/1caaa13cb45cba11c42b2da3045a5f6b3b855121
X-GitHub-Login: infinisil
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
