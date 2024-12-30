From: "Roshan Kumar" <roshaen09@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.openwisp-controller: init at 1.1.0
Date: Mon, 30 Dec 2024 16:05:42 +0000
Message-ID: <369437.patch.a25b24556d55@nixpkgs.nixlore.dev>
In-Reply-To: <369437@nixpkgs.nixlore.dev>
References: <369437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369437/commits/a25b24556d55f9e7a1d9ffd7161e833563579ba4
X-GitHub-Login: youhaveme9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openwisp-controller/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/openwisp-controller/default.nix b/pkgs/development/python-modules/openwisp-controller/default.nix
index 974349b2d71b..b9c21f798360 100644
--- a/pkgs/development/python-modules/openwisp-controller/default.nix
+++ b/pkgs/development/python-modules/openwisp-controller/default.nix
@@ -30,4 +30,4 @@ buildPythonPackage rec {
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ youhaveme9 ];
   };
-}
\ No newline at end of file
+}
