From: "Matt Traudt" <sirmatt@ksu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] ludios_wpull: re-add ivan as maintainer
Date: Fri, 21 Jun 2024 21:32:59 +0000
Message-ID: <321601.patch.af7e11ef1398@nixpkgs.nixlore.dev>
In-Reply-To: <321601@nixpkgs.nixlore.dev>
References: <321601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321601/commits/af7e11ef1398916e480836cdd0976f1e7e83f8e7
X-GitHub-Login: pastly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ludios_wpull/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/ludios_wpull/default.nix b/pkgs/development/python-modules/ludios_wpull/default.nix
index 747ab7ce79ad..99acfde2c821 100644
--- a/pkgs/development/python-modules/ludios_wpull/default.nix
+++ b/pkgs/development/python-modules/ludios_wpull/default.nix
@@ -62,6 +62,7 @@ in with py.pkgs; buildPythonPackage rec {
     description = "Web crawler; fork of wpull used by grab-site";
     homepage = "https://github.com/ArchiveTeam/ludios_wpull";
     license = lib.licenses.gpl3;
+    maintainers = with maintainers; [ ivan ];
     broken = lib.versions.major tornado.version != "6";
   };
 }
