From: "lunik1" <ch.gpg@themaw.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfsdump: 3.1.12 -> 3.2.0
Date: Tue, 03 Sep 2024 23:35:55 +0000
Message-ID: <339367.patch.c52aa439e002@nixpkgs.nixlore.dev>
In-Reply-To: <339367@nixpkgs.nixlore.dev>
References: <339367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339367/commits/c52aa439e002d4795119720d9cb5df57105d1155
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfsdump/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfsdump/package.nix b/pkgs/by-name/xf/xfsdump/package.nix
index 0ba301046c30..fe9cc55bbd26 100644
--- a/pkgs/by-name/xf/xfsdump/package.nix
+++ b/pkgs/by-name/xf/xfsdump/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation rec {
   pname = "xfsdump";
-  version = "3.1.12";
+  version = "3.2.0";
 
   src = fetchurl {
     url = "mirror://kernel/linux/utils/fs/xfs/${pname}/${pname}-${version}.tar.xz";
-    sha256 = "sha256-85xMGzBrLdfsl5wOlNYP5pCD0uz5rwUcrF7zvtdyx0o=";
+    sha256 = "sha256-KRTbvh68iMfZOtiOIgqlfavEPSFuEfBiIcAe3zzBBzI=";
   };
 
   nativeBuildInputs = [
