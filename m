From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.qemu: add maintainer davhau
Date: Fri, 02 Feb 2024 09:25:52 +0000
Message-ID: <285760.patch.ddbfc50d8f53@nixpkgs.nixlore.dev>
In-Reply-To: <285760@nixpkgs.nixlore.dev>
References: <285760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285760/commits/ddbfc50d8f539cbaeb5222e151168ba5d4681548
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qemu/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/qemu/default.nix b/pkgs/development/python-modules/qemu/default.nix
index 3c9c4bfafec2..41482df0c398 100644
--- a/pkgs/development/python-modules/qemu/default.nix
+++ b/pkgs/development/python-modules/qemu/default.nix
@@ -31,6 +31,6 @@ buildPythonPackage rec {
     homepage = "http://www.qemu.org/";
     description = "Python tooling used by the QEMU project to build, configure, and test QEMU";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ devplayer0 ];
+    maintainers = with maintainers; [ devplayer0 davhau ];
   };
 }
