From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/29] python3Packages.connexion: remove elohmeier as maintainer
Date: Fri, 14 Jun 2024 07:23:58 +0000
Message-ID: <319746.patch.5c30a93216d8@nixpkgs.nixlore.dev>
In-Reply-To: <319746@nixpkgs.nixlore.dev>
References: <319746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319746/commits/5c30a93216d8ba5875bbdf90b19fa3ec66f99105
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/connexion/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/connexion/default.nix b/pkgs/development/python-modules/connexion/default.nix
index f48debb7582e..6c8373b3fad2 100644
--- a/pkgs/development/python-modules/connexion/default.nix
+++ b/pkgs/development/python-modules/connexion/default.nix
@@ -95,6 +95,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/spec-first/connexion";
     changelog = "https://github.com/spec-first/connexion/releases/tag/${version}";
     license = licenses.asl20;
-    maintainers = with maintainers; [ elohmeier ];
   };
 }
