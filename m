From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] debian-archive-keyring: avoid parameterize pname
Date: Sun, 26 Nov 2023 10:24:17 +0000
Message-ID: <270095.patch.1e410db2dca2@nixpkgs.nixlore.dev>
In-Reply-To: <270095@nixpkgs.nixlore.dev>
References: <270095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270095/commits/1e410db2dca21aa6b4fc58a43c6a73fd5d55ae70
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/debian-archive-keyring/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/debian-archive-keyring/package.nix b/pkgs/by-name/de/debian-archive-keyring/package.nix
index a4f8e9ca5cf1..5604d538951c 100644
--- a/pkgs/by-name/de/debian-archive-keyring/package.nix
+++ b/pkgs/by-name/de/debian-archive-keyring/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitLab {
     domain = "salsa.debian.org";
     owner = "release-team";
-    repo = "${finalAttrs.pname}";
+    repo = "debian-archive-keyring";
     rev = "${finalAttrs.version}";
     hash = "sha256-RjHC4AJ0xyVmELVjX/WBmZYsKWFqcg8F5j+9+18jwj4=";
   };
