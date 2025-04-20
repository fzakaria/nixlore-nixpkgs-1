From: "Alexis Praga" <alexis@praga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gatk: 4.6.1.0 -> 4.6.2.0
Date: Sun, 20 Apr 2025 20:17:30 +0000
Message-ID: <400382.patch.b83e30d7827c@nixpkgs.nixlore.dev>
In-Reply-To: <400382@nixpkgs.nixlore.dev>
References: <400382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400382/commits/b83e30d7827cfd3c094b37d265ad4d1be643eeee
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gatk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gatk/package.nix b/pkgs/by-name/ga/gatk/package.nix
index b130f3c84a39..d66c9c8739dd 100644
--- a/pkgs/by-name/ga/gatk/package.nix
+++ b/pkgs/by-name/ga/gatk/package.nix
@@ -9,10 +9,10 @@
 
 stdenv.mkDerivation rec {
   pname = "gatk";
-  version = "4.6.1.0";
+  version = "4.6.2.0";
   src = fetchzip {
     url = "https://github.com/broadinstitute/gatk/releases/download/${version}/gatk-${version}.zip";
-    sha256 = "sha256-jVrFhLgHPIcWFCP3FU+LxR+UE+lVRzE6WZuLfwdL708=";
+    sha256 = "sha256-I2p7BLh4q0i8qn1fTbzsaKVnCkMrPIxEpBUjOxNxgxI=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
