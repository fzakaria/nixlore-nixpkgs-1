From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spiped: 1.6.3 -> 1.6.4
Date: Thu, 03 Apr 2025 02:40:25 +0000
Message-ID: <395641.patch.cd6cec430f4d@nixpkgs.nixlore.dev>
In-Reply-To: <395641@nixpkgs.nixlore.dev>
References: <395641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395641/commits/cd6cec430f4dd2799283dbd7091f0595ddfeea43
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spiped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spiped/package.nix b/pkgs/by-name/sp/spiped/package.nix
index e45caedb7c07..068e248cb56b 100644
--- a/pkgs/by-name/sp/spiped/package.nix
+++ b/pkgs/by-name/sp/spiped/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation rec {
   pname = "spiped";
-  version = "1.6.3";
+  version = "1.6.4";
 
   src = fetchurl {
     url = "https://www.tarsnap.com/spiped/spiped-${version}.tgz";
-    hash = "sha256-cMUwcNu7ENFEJ1Sur7AbCOyCkgPUECNkfb8aFDXuSmU=";
+    hash = "sha256-Qk+003adkSsE3kPSHMMnSM39MSHE8dJtVJmSpUZ44Go=";
   };
 
   buildInputs = [ openssl ];
