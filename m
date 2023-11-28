From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.canmatrix: add changelog to meta
Date: Tue, 28 Nov 2023 05:26:40 +0000
Message-ID: <270563.patch.a90ce20c9c8c@nixpkgs.nixlore.dev>
In-Reply-To: <270563@nixpkgs.nixlore.dev>
References: <270563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270563/commits/a90ce20c9c8c3bec5967954e694abc300bb65aa1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/canmatrix/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/canmatrix/default.nix b/pkgs/development/python-modules/canmatrix/default.nix
index 147b2efc3fc8..866bcdfdd449 100644
--- a/pkgs/development/python-modules/canmatrix/default.nix
+++ b/pkgs/development/python-modules/canmatrix/default.nix
@@ -55,8 +55,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "canmatrix" ];
 
   meta = with lib; {
-    homepage = "https://github.com/ebroecker/canmatrix";
     description = "Support and convert several CAN (Controller Area Network) database formats .arxml .dbc .dbf .kcd .sym fibex xls(x)";
+    homepage = "https://github.com/ebroecker/canmatrix";
+    changelog = "https://github.com/ebroecker/canmatrix/releases/tag/${version}";
     license = licenses.bsd2;
     maintainers = with maintainers; [ sorki ];
   };
