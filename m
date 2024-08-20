From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/85] phoronix-test-suite: change `${pname}` to string literal
Date: Tue, 20 Aug 2024 23:29:53 +0000
Message-ID: <336195.patch.eb7bf28a3933@nixpkgs.nixlore.dev>
In-Reply-To: <336195@nixpkgs.nixlore.dev>
References: <336195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336195/commits/eb7bf28a3933fd7e05bb0bc69750a26182d92c86
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/phoronix-test-suite/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/phoronix-test-suite/default.nix b/pkgs/tools/misc/phoronix-test-suite/default.nix
index cb4762c412f1..8c7453a4fcea 100644
--- a/pkgs/tools/misc/phoronix-test-suite/default.nix
+++ b/pkgs/tools/misc/phoronix-test-suite/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
   version = "10.8.4";
 
   src = fetchurl {
-    url = "https://phoronix-test-suite.com/releases/${pname}-${version}.tar.gz";
+    url = "https://phoronix-test-suite.com/releases/phoronix-test-suite-${version}.tar.gz";
     sha256 = "sha256-HyCS1TbAoxk+/FPkpQ887mXA7xp40x5UBPHGY//3t/Q=";
   };
 
