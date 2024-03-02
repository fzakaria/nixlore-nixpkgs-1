From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pyp: remove restriction on 3.10
Date: Sat, 02 Mar 2024 01:24:52 +0000
Message-ID: <292693.patch.5211205ca9a4@nixpkgs.nixlore.dev>
In-Reply-To: <292693@nixpkgs.nixlore.dev>
References: <292693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292693/commits/5211205ca9a44c3eff29c940d4238bd87aa733fc
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 839bb25e44e6..9d6338538841 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12341,8 +12341,7 @@ with pkgs;
 
   pywal = with python3Packages; toPythonApplication pywal;
 
-  # pyp: tests fail on Python 3.11 -- why?
-  pyp = with python310Packages; toPythonApplication pyp;
+  pyp = with python3Packages; toPythonApplication pyp;
 
   pystring = callPackage ../development/libraries/pystring { };
 
