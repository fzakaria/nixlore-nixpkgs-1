From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dar: 2.7.17 -> 2.7.18
Date: Wed, 21 May 2025 15:15:26 +0000
Message-ID: <409456.patch.7d08d67ed967@nixpkgs.nixlore.dev>
In-Reply-To: <409456@nixpkgs.nixlore.dev>
References: <409456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409456/commits/7d08d67ed9677f7ff9b5eb7ef1816ab89e5d14b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/dar/package.nix b/pkgs/by-name/da/dar/package.nix
index 3c31e3e19999..471ce76e6347 100644
--- a/pkgs/by-name/da/dar/package.nix
+++ b/pkgs/by-name/da/dar/package.nix
@@ -21,12 +21,12 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "2.7.17";
+  version = "2.7.18";
   pname = "dar";
 
   src = fetchzip {
     url = "mirror://sourceforge/dar/${pname}-${version}.tar.gz";
-    sha256 = "sha256-mX99mMiYJ3EDhb96fEMR/E5rnhLe1Ds/21o4EhOVgVo=";
+    sha256 = "sha256-Vh82QsUdWASQpejlqxb/rK1CkA52E0ODtvxXb5kadMg=";
   };
 
   outputs = [
