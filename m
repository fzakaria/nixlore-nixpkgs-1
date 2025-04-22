From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deconz: 2.28.1 -> 2.29.5
Date: Tue, 22 Apr 2025 12:49:36 +0000
Message-ID: <400836.patch.46ce4a9f3faf@nixpkgs.nixlore.dev>
In-Reply-To: <400836@nixpkgs.nixlore.dev>
References: <400836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400836/commits/46ce4a9f3faf60bff0b5ad3dd2f686e2d372be37
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/deconz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/deconz/default.nix b/pkgs/servers/deconz/default.nix
index ab6e4c312178..62dd20a976d7 100644
--- a/pkgs/servers/deconz/default.nix
+++ b/pkgs/servers/deconz/default.nix
@@ -17,11 +17,11 @@
 
 stdenv.mkDerivation rec {
   pname = "deconz";
-  version = "2.28.1";
+  version = "2.29.5";
 
   src = fetchurl {
     url = "https://deconz.dresden-elektronik.de/ubuntu/beta/deconz-${version}-qt5.deb";
-    sha256 = "sha256-uHbo0XerUx81o7gXK570iJKiotkQ0aCXUVcyYelMu4k=";
+    sha256 = "sha256-vUMnxduQfZv6YHA2hRnhbKf9sBvVCCE2n4ZnutmaRpw=";
   };
 
   nativeBuildInputs = [
