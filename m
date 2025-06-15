From: "Gurjaka" <esartia.gurika@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.qtile: add gurjaka to maintainers
Date: Sun, 15 Jun 2025 23:46:20 +0000
Message-ID: <417096.patch.edc878fa3cec@nixpkgs.nixlore.dev>
In-Reply-To: <417096@nixpkgs.nixlore.dev>
References: <417096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417096/commits/edc878fa3cec5190aeff397904d422709158af2e
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qtile/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
index 63d39dc595c1..0ef847de6d72 100644
--- a/pkgs/development/python-modules/qtile/default.nix
+++ b/pkgs/development/python-modules/qtile/default.nix
@@ -32,7 +32,6 @@
   nixosTests,
   extraPackages ? [ ],
 }:
-
 buildPythonPackage rec {
   pname = "qtile";
   version = "0.31.0";
@@ -112,6 +111,7 @@ buildPythonPackage rec {
     maintainers = with maintainers; [
       arjan-s
       sigmanificient
+      gurjaka
     ];
   };
 }
