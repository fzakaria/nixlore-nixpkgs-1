From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pypng: update homepage
Date: Wed, 16 Apr 2025 20:29:05 +0000
Message-ID: <399313.patch.f20ed971f4df@nixpkgs.nixlore.dev>
In-Reply-To: <399313@nixpkgs.nixlore.dev>
References: <399313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399313/commits/f20ed971f4df61a7aec806d53e87153e8be0517d
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`src` was updated, but homepage continues to point to the archived
GitHub repo.
---
 pkgs/development/python-modules/pypng/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pypng/default.nix b/pkgs/development/python-modules/pypng/default.nix
index b213911b9e1f..be710819fff5 100644
--- a/pkgs/development/python-modules/pypng/default.nix
+++ b/pkgs/development/python-modules/pypng/default.nix
@@ -40,7 +40,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Pure Python library for PNG image encoding/decoding";
-    homepage = "https://github.com/drj11/pypng";
+    homepage = "https://gitlab.com/drj11/pypng";
     license = licenses.mit;
     maintainers = with maintainers; [ prusnak ];
   };
