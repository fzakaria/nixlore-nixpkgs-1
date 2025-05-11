From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s3backer: 2.1.3 -> 2.1.4
Date: Sun, 11 May 2025 13:06:47 +0000
Message-ID: <406165.patch.86a5b55c3a7b@nixpkgs.nixlore.dev>
In-Reply-To: <406165@nixpkgs.nixlore.dev>
References: <406165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406165/commits/86a5b55c3a7b8349a32e1375f78376bdbddc3ccd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s3/s3backer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/s3/s3backer/package.nix b/pkgs/by-name/s3/s3backer/package.nix
index 51945c40b108..eb4312c0b7bc 100644
--- a/pkgs/by-name/s3/s3backer/package.nix
+++ b/pkgs/by-name/s3/s3backer/package.nix
@@ -11,10 +11,10 @@
 
 stdenv.mkDerivation rec {
   pname = "s3backer";
-  version = "2.1.3";
+  version = "2.1.4";
 
   src = fetchFromGitHub {
-    sha256 = "sha256-BttU5wdnifhsFPdNX3yb/l12biskzED72v0Qfxi7FWU=";
+    sha256 = "sha256-QOTQsU2R68217eO2+2yZhBWtjAdkHuVRbCGv1JD0YLQ=";
     rev = version;
     repo = "s3backer";
     owner = "archiecobbs";
