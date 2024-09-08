From: "Raf Gemmail" <rafiq@dreamthought.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-brandy: 1.23.2 -> 1.23.3
Date: Sun, 08 Sep 2024 11:35:35 +0000
Message-ID: <340502.patch.7d7f7dfa0d65@nixpkgs.nixlore.dev>
In-Reply-To: <340502@nixpkgs.nixlore.dev>
References: <340502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340502/commits/7d7f7dfa0d65fcbf03440cfd202dab1adbf812cf
X-GitHub-Login: fiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matrix-brandy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-brandy/package.nix b/pkgs/by-name/ma/matrix-brandy/package.nix
index 2733c97598e8..a51347e908b8 100644
--- a/pkgs/by-name/ma/matrix-brandy/package.nix
+++ b/pkgs/by-name/ma/matrix-brandy/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "matrix-brandy";
-  version = "1.23.2";
+  version = "1.23.3";
 
   src = fetchFromGitHub {
     owner = "stardot";
     repo = "MatrixBrandy";
     rev = "V${version}";
-    hash = "sha256-alyg4AQ1nSISk3NwniTurRVWeUp1q/SQjK2loek8bfI=";
+    hash = "sha256-jw5SxCQ2flvCjO/JO3BHpnpt31wBsBxDkVH7uwVxTS0=";
   };
 
   buildInputs = [
