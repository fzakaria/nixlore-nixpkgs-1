From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.yapsy: fix license
Date: Tue, 09 Apr 2024 13:12:37 +0000
Message-ID: <302832.patch.38955a7203f9@nixpkgs.nixlore.dev>
In-Reply-To: <302832@nixpkgs.nixlore.dev>
References: <302832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302832/commits/38955a7203f9cbb6bb783a8e74f5b7355082587a
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://yapsy.sourceforge.net/#license
---
 pkgs/development/python-modules/yapsy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/yapsy/default.nix b/pkgs/development/python-modules/yapsy/default.nix
index d2bec1c7b3a2..044ce2cf8318 100644
--- a/pkgs/development/python-modules/yapsy/default.nix
+++ b/pkgs/development/python-modules/yapsy/default.nix
@@ -30,6 +30,6 @@ buildPythonPackage {
   meta = with lib; {
     homepage = "https://yapsy.sourceforge.net/";
     description = "Yet another plugin system";
-    license = licenses.bsd0;
+    license = licenses.bsd2;
   };
 }
