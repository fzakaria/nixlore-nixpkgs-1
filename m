From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.coffea: 2024.9.0 -> 2024.10.0
Date: Thu, 17 Oct 2024 07:04:12 +0000
Message-ID: <349221.patch.b941b04105a3@nixpkgs.nixlore.dev>
In-Reply-To: <349221@nixpkgs.nixlore.dev>
References: <349221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349221/commits/b941b04105a3882198552d6601de3a29aaf9f736
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/CoffeaTeam/coffea/compare/refs/tags/v2024.9.0...v2024.10.0

Changelog: https://github.com/CoffeaTeam/coffea/releases/tag/v2024.10.0
---
 pkgs/development/python-modules/coffea/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coffea/default.nix b/pkgs/development/python-modules/coffea/default.nix
index cd97bc6cbd1a..9f148a4beabe 100644
--- a/pkgs/development/python-modules/coffea/default.nix
+++ b/pkgs/development/python-modules/coffea/default.nix
@@ -42,14 +42,14 @@
 
 buildPythonPackage rec {
   pname = "coffea";
-  version = "2024.9.0";
+  version = "2024.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CoffeaTeam";
     repo = "coffea";
     rev = "refs/tags/v${version}";
-    hash = "sha256-IX9c1EhQfFF2Gsn8atxngJ4gpgrwX5SnolUQ3nphhUY=";
+    hash = "sha256-n17L/IuJGjDdYhVxW7Q0Qgeg+Y+pz9GphUxpLY4vXDM=";
   };
 
   build-system = [
