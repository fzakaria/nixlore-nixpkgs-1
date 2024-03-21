From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pyp: remove restriction on 3.10
Date: Thu, 21 Mar 2024 01:35:03 +0000
Message-ID: <297597.patch.efd1db87c845@nixpkgs.nixlore.dev>
In-Reply-To: <297597@nixpkgs.nixlore.dev>
References: <297597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297597/commits/efd1db87c845541c4d99a8b1ef47b61066e6b94f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5211205ca9a44c3eff29c940d4238bd87aa733fc)
---
 pkgs/top-level/all-packages.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2c5c16473b2c..fef0d6a77080 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12440,8 +12440,7 @@ with pkgs;
 
   pywal = with python3Packages; toPythonApplication pywal;
 
-  # pyp: tests fail on Python 3.11 -- why?
-  pyp = with python310Packages; toPythonApplication pyp;
+  pyp = with python3Packages; toPythonApplication pyp;
 
   pystring = callPackage ../development/libraries/pystring { };
 
