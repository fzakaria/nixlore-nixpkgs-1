From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mov-cli: 4.4.16 -> 4.4.18
Date: Tue, 18 Feb 2025 10:20:54 +0000
Message-ID: <383073.patch.cafb803cba1e@nixpkgs.nixlore.dev>
In-Reply-To: <383073@nixpkgs.nixlore.dev>
References: <383073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383073/commits/cafb803cba1e13a6d4f626e2270322d5d2fea556
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mov-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mov-cli/package.nix b/pkgs/by-name/mo/mov-cli/package.nix
index 0e0c0004ebe3..c1980c975fa5 100644
--- a/pkgs/by-name/mo/mov-cli/package.nix
+++ b/pkgs/by-name/mo/mov-cli/package.nix
@@ -9,7 +9,7 @@
 
 let
   pname = "mov-cli";
-  version = "4.4.16";
+  version = "4.4.18";
 in
 python3.pkgs.buildPythonPackage {
   inherit pname version;
@@ -19,7 +19,7 @@ python3.pkgs.buildPythonPackage {
     owner = "mov-cli";
     repo = "mov-cli";
     tag = version;
-    hash = "sha256-hOnbBXzg9S0pqEcdXVrdG+P9tLqE8NC++ppOwqd+y+M=";
+    hash = "sha256-4NgDhxBL2llla0248hAflVbqFaRUmITCafLHQWagLOM=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
