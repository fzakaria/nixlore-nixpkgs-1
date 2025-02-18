From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liferea: 1.15.8 -> 1.16-RC1
Date: Tue, 18 Feb 2025 12:10:44 +0000
Message-ID: <383090.patch.9c9b50a0d6a4@nixpkgs.nixlore.dev>
In-Reply-To: <383090@nixpkgs.nixlore.dev>
References: <383090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383090/commits/9c9b50a0d6a4f9a341945003fa5ae757fd7988dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liferea/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liferea/package.nix b/pkgs/by-name/li/liferea/package.nix
index 9490f4b5f502..2bb9eb4d7a86 100644
--- a/pkgs/by-name/li/liferea/package.nix
+++ b/pkgs/by-name/li/liferea/package.nix
@@ -26,11 +26,11 @@
 
 stdenv.mkDerivation rec {
   pname = "liferea";
-  version = "1.15.8";
+  version = "1.16-RC1";
 
   src = fetchurl {
     url = "https://github.com/lwindolf/${pname}/releases/download/v${version}/${pname}-${version}.tar.bz2";
-    hash = "sha256-eBnysEppgYar2QEHq4P+5blmBgrW4H0jHPmYMXri8f8=";
+    hash = "sha256-V9Ai0EYj7WXMUSAC3yglzU7FbdTn9HM1L4TBDNNg/xo=";
   };
 
   nativeBuildInputs = [
