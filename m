From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/29] python3Packages.python-ethtool: remove elohmeier as maintainer
Date: Fri, 14 Jun 2024 07:24:05 +0000
Message-ID: <319746.patch.8acc49b713af@nixpkgs.nixlore.dev>
In-Reply-To: <319746@nixpkgs.nixlore.dev>
References: <319746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319746/commits/8acc49b713afcf7c6ee65f7fdfc6228d588551cf
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-ethtool/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-ethtool/default.nix b/pkgs/development/python-modules/python-ethtool/default.nix
index d028d1af2429..b140db8c9f22 100644
--- a/pkgs/development/python-modules/python-ethtool/default.nix
+++ b/pkgs/development/python-modules/python-ethtool/default.nix
@@ -31,6 +31,5 @@ buildPythonPackage rec {
     description = "Python bindings for the ethtool kernel interface";
     homepage = "https://github.com/fedora-python/python-ethtool";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ elohmeier ];
   };
 }
