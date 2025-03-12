From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnf4: 4.22.0 -> 4.23.0
Date: Wed, 12 Mar 2025 13:05:48 +0000
Message-ID: <389215.patch.27770d026081@nixpkgs.nixlore.dev>
In-Reply-To: <389215@nixpkgs.nixlore.dev>
References: <389215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389215/commits/27770d026081b507653b9c7df9ab64f1449582c2
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rpm-software-management/dnf/releases/tag/4.23.0

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/development/python-modules/dnf4/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dnf4/default.nix b/pkgs/development/python-modules/dnf4/default.nix
index c8d675d7b6ea..980e49b917b6 100644
--- a/pkgs/development/python-modules/dnf4/default.nix
+++ b/pkgs/development/python-modules/dnf4/default.nix
@@ -18,7 +18,7 @@ in
 
 buildPythonPackage rec {
   pname = "dnf4";
-  version = "4.22.0";
+  version = "4.23.0";
   format = "other";
 
   outputs = [
@@ -30,8 +30,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "rpm-software-management";
     repo = "dnf";
-    rev = version;
-    hash = "sha256-I79cwK+xPmHS3z8/rKar5G5EbK6IYq0Ypq9KrShJ3sg=";
+    tag = version;
+    hash = "sha256-qlOnFtEURhyxfsprhRaYUj141vZJp8qMjLpP1wGxikw=";
   };
 
   patches = [ ./fix-python-install-dir.patch ];
