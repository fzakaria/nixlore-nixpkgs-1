From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] wcc: fix source hash
Date: Sat, 17 May 2025 18:34:07 +0000
Message-ID: <408088.patch.a6bc3c12bce7@nixpkgs.nixlore.dev>
In-Reply-To: <408088@nixpkgs.nixlore.dev>
References: <408088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408088/commits/a6bc3c12bce7e39abe5128e7e5193ac6153b43e6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wc/wcc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wc/wcc/package.nix b/pkgs/by-name/wc/wcc/package.nix
index b15cf8185319..e753f7f3fd73 100644
--- a/pkgs/by-name/wc/wcc/package.nix
+++ b/pkgs/by-name/wc/wcc/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation {
     owner = "endrazine";
     repo = "wcc";
     rev = "8cbb49345d9596dfd37bd1b681753aacaab96475";
-    hash = "sha256-f19EqkXJ97k0gjVBEBLzfNqYZ/J7sCCGBEeFsSax3uU=";
+    hash = "sha256-TYYtnMlrp/wbrTmwd3n90Uni7WE54gK6zKSBg4X9ZfA=";
     deepClone = true;
     fetchSubmodules = true;
   };
