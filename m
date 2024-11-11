From: =?utf-8?q?Cl=C3=A9ment?= <clement2104.boillot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.isodate: add drawbu as maintainer
Date: Mon, 11 Nov 2024 17:53:22 +0000
Message-ID: <355241.patch.0e92c446a5b3@nixpkgs.nixlore.dev>
In-Reply-To: <355241@nixpkgs.nixlore.dev>
References: <355241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355241/commits/0e92c446a5b34003319124dba98374569c807071
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/isodate/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/isodate/default.nix b/pkgs/development/python-modules/isodate/default.nix
index f0e616ea30d7..9acb5af31d22 100644
--- a/pkgs/development/python-modules/isodate/default.nix
+++ b/pkgs/development/python-modules/isodate/default.nix
@@ -29,5 +29,6 @@ buildPythonPackage rec {
     description = "ISO 8601 date/time parser";
     homepage = "http://cheeseshop.python.org/pypi/isodate";
     license = lib.licenses.bsd0;
+    maintainers = with lib.maintainers; [ drawbu ];
   };
 }
