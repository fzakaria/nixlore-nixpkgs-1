From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ser2net: 4.6.4 -> 4.6.5
Date: Wed, 21 May 2025 02:59:31 +0000
Message-ID: <409270.patch.5f726a4bd9ae@nixpkgs.nixlore.dev>
In-Reply-To: <409270@nixpkgs.nixlore.dev>
References: <409270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409270/commits/5f726a4bd9aee2e29f435009822e00f0e59ed402
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/ser2net/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/ser2net/package.nix b/pkgs/by-name/se/ser2net/package.nix
index 5f407c8689ff..3a4688b4985d 100644
--- a/pkgs/by-name/se/ser2net/package.nix
+++ b/pkgs/by-name/se/ser2net/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ser2net";
-  version = "4.6.4";
+  version = "4.6.5";
 
   src = fetchFromGitHub {
     owner = "cminyard";
     repo = "ser2net";
     rev = "v${version}";
-    hash = "sha256-acj9D23J5FvcCasBq5GrPgtsStJrzanTpbKINuy/sqI=";
+    hash = "sha256-Iyr0ix+V9EXK01RceVQLc37tN/b83TvhUfuD+HSUjc0=";
   };
 
   passthru = {
