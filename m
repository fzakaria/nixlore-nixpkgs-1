From: "Samuel Tam" <heiyiutam@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] freeimage: unstable-2024-04-18 -> 3.18.0-unstable-2024-04-18
Date: Tue, 31 Dec 2024 20:02:05 +0000
Message-ID: <369766.patch.2c5316d3e6da@nixpkgs.nixlore.dev>
In-Reply-To: <369766@nixpkgs.nixlore.dev>
References: <369766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369766/commits/2c5316d3e6dacd39c0dc0e3be0335bb2221b8f04
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow versioning convention.

Co-authored-by: Yueh-Shun Li <shamrocklee@posteo.net>
---
 pkgs/by-name/fr/freeimage/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/freeimage/package.nix b/pkgs/by-name/fr/freeimage/package.nix
index 111bc6fb4970..bb8f8bb2ea9c 100644
--- a/pkgs/by-name/fr/freeimage/package.nix
+++ b/pkgs/by-name/fr/freeimage/package.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "freeimage";
-  version = "unstable-2024-04-18";
+  version = "3.18.0-unstable-2024-04-18";
 
   src = fetchsvn {
     url = "svn://svn.code.sf.net/p/freeimage/svn/";
