From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dtv-scan-tables: 2022-04-30-57ed29822750 -> 2024-03-24-7098bdd27548
Date: Sun, 05 May 2024 17:40:27 +0000
Message-ID: <309331.patch.66daba4ef0c3@nixpkgs.nixlore.dev>
In-Reply-To: <309331@nixpkgs.nixlore.dev>
References: <309331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309331/commits/66daba4ef0c3aec2078f18022fac01d9008a6a34
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dtv-scan-tables/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dt/dtv-scan-tables/package.nix b/pkgs/by-name/dt/dtv-scan-tables/package.nix
index ee70a721b882..0009fdb63ab4 100644
--- a/pkgs/by-name/dt/dtv-scan-tables/package.nix
+++ b/pkgs/by-name/dt/dtv-scan-tables/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dtv-scan-tables";
-  version = "2022-04-30-57ed29822750";
+  version = "2024-03-24-7098bdd27548";
 
   src = fetchurl {
     url = "https://linuxtv.org/downloads/dtv-scan-tables/dtv-scan-tables-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-amJoqjkkWTePo6E5IvwBWj+mP/gi9LDWTTPXE1Cm7J4=";
+    hash = "sha256-P0yJgbOkgpBms5arwNonDlx+Z0tdGQ6SUyoGlRoH6Y4=";
   };
 
   nativeBuildInputs = [
