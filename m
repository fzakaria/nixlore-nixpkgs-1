From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coffea: 2025.3.0 -> 0.7.29
Date: Mon, 07 Jul 2025 16:09:05 +0000
Message-ID: <423243.patch.305199ce4911@nixpkgs.nixlore.dev>
In-Reply-To: <423243@nixpkgs.nixlore.dev>
References: <423243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423243/commits/305199ce4911c18fe0be7bb6477c5c2394b66586
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/CoffeaTeam/coffea/compare/refs/tags/v2025.3.0...refs/tags/v0.7.29

Changelog: https://github.com/CoffeaTeam/coffea/releases/tag/v0.7.29
---
 pkgs/development/python-modules/coffea/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coffea/default.nix b/pkgs/development/python-modules/coffea/default.nix
index 9f304d6fe416..8b4b837f845c 100644
--- a/pkgs/development/python-modules/coffea/default.nix
+++ b/pkgs/development/python-modules/coffea/default.nix
@@ -42,14 +42,14 @@
 
 buildPythonPackage rec {
   pname = "coffea";
-  version = "2025.3.0";
+  version = "0.7.29";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CoffeaTeam";
     repo = "coffea";
     tag = "v${version}";
-    hash = "sha256-NZ3r/Dyw5bB4qOO29DUAARPzdJJxgR9OO9LxVu3YbNo=";
+    hash = "sha256-eHc1qRc/vewhX1fCZ5Kyq7oHE+67NNqKSz8EBpCfC+k=";
   };
 
   build-system = [
