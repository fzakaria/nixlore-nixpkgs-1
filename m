From: "Patrick Brogan" <pbrogan12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snowsql: 1.3.0 -> 1.3.3
Date: Sun, 09 Mar 2025 23:09:09 +0000
Message-ID: <388556.patch.fffcb82221b6@nixpkgs.nixlore.dev>
In-Reply-To: <388556@nixpkgs.nixlore.dev>
References: <388556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388556/commits/fffcb82221b67b975caa0b076bbae7a5e396cca4
X-GitHub-Login: pbrogan12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snowsql/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snowsql/package.nix b/pkgs/by-name/sn/snowsql/package.nix
index ac72739b7cd6..46a84bacf27c 100644
--- a/pkgs/by-name/sn/snowsql/package.nix
+++ b/pkgs/by-name/sn/snowsql/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation rec {
   pname = "snowsql";
-  version = "1.3.0";
+  version = "1.3.3";
 
   src = fetchurl {
     url = "https://sfc-repo.snowflakecomputing.com/snowsql/bootstrap/${lib.versions.majorMinor version}/linux_x86_64/snowflake-snowsql-${version}-1.x86_64.rpm";
-    sha256 = "sha256-KKCCj+pIwWhuzOuxljQ8Y11mAwD/GONspbXuPAMBdhE=";
+    sha256 = "sha256-BedOcd3ZllzMSZ6hjs1BG0o9TEg3aJKtLzutOE3nI1s=";
   };
 
   nativeBuildInputs = [
