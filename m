From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.coffea: 2024.8.0 -> 2024.8.1
Date: Mon, 19 Aug 2024 14:19:33 +0000
Message-ID: <335828.patch.ab18d221afe3@nixpkgs.nixlore.dev>
In-Reply-To: <335828@nixpkgs.nixlore.dev>
References: <335828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335828/commits/ab18d221afe3e52c3335bf48c1fe09fa3492d96b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/CoffeaTeam/coffea/compare/refs/tags/v2024.8.0...v2024.8.1

Changelog: https://github.com/CoffeaTeam/coffea/releases/tag/v2024.8.1
---
 pkgs/development/python-modules/coffea/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coffea/default.nix b/pkgs/development/python-modules/coffea/default.nix
index aabe21b1b748..12362b4dc16f 100644
--- a/pkgs/development/python-modules/coffea/default.nix
+++ b/pkgs/development/python-modules/coffea/default.nix
@@ -42,7 +42,7 @@
 
 buildPythonPackage rec {
   pname = "coffea";
-  version = "2024.8.0";
+  version = "2024.8.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -51,7 +51,7 @@ buildPythonPackage rec {
     owner = "CoffeaTeam";
     repo = "coffea";
     rev = "refs/tags/v${version}";
-    hash = "sha256-ghqJHTvCKAbbHPPwMVGxGqOV3fc25Gocs5VKebcb074=";
+    hash = "sha256-tFNBtjIxcn+Ux+QNWBbRCmCkgMuddodnKmeRCfT3PEs=";
   };
 
   build-system = [
