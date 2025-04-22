From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pettingzoo: 1.25.1 -> 1.25.0
Date: Tue, 22 Apr 2025 15:29:28 +0000
Message-ID: <400871.patch.afdf5aaaadf6@nixpkgs.nixlore.dev>
In-Reply-To: <400871@nixpkgs.nixlore.dev>
References: <400871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400871/commits/afdf5aaaadf616ad30a6cc9deb48282435381a38
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Farama-Foundation/PettingZoo/compare/refs/tags/1.25.1...refs/tags/1.25.0

Changelog: https://github.com/Farama-Foundation/PettingZoo/releases/tag/1.25.0
---
 pkgs/development/python-modules/pettingzoo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pettingzoo/default.nix b/pkgs/development/python-modules/pettingzoo/default.nix
index f5f2926b9a89..71c456c48f36 100644
--- a/pkgs/development/python-modules/pettingzoo/default.nix
+++ b/pkgs/development/python-modules/pettingzoo/default.nix
@@ -33,14 +33,14 @@
 
 buildPythonPackage rec {
   pname = "pettingzoo";
-  version = "1.25.1";
+  version = "1.25.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Farama-Foundation";
     repo = "PettingZoo";
     tag = version;
-    hash = "sha256-e25+UNCGjBOAt2f440d6W4lvhxKXRmwLfDvNxeC2Jfk=";
+    hash = "sha256-hQe/TMlLG//Bn8aaSo0/FPOUvOEyKfztuTIS7SMsUQ4=";
   };
 
   build-system = [
