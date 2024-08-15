From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] shapelib: add meta.changelog
Date: Thu, 15 Aug 2024 03:50:28 +0000
Message-ID: <334765.patch.0cc1757a4282@nixpkgs.nixlore.dev>
In-Reply-To: <334765@nixpkgs.nixlore.dev>
References: <334765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334765/commits/0cc1757a42827a72c71b248b3884897a3309af78
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shapelib/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sh/shapelib/package.nix b/pkgs/by-name/sh/shapelib/package.nix
index f61012840e9d..8bcf103d8403 100644
--- a/pkgs/by-name/sh/shapelib/package.nix
+++ b/pkgs/by-name/sh/shapelib/package.nix
@@ -22,5 +22,6 @@ stdenv.mkDerivation rec {
     homepage = "http://shapelib.maptools.org/";
     license = licenses.gpl2;
     maintainers = with maintainers; teams.geospatial.members ++ [ ehmry ];
+    changelog = "http://shapelib.maptools.org/release.html";
   };
 }
