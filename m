From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.islpy: 2025.1.2 -> 2025.1.3
Date: Sat, 12 Apr 2025 09:23:57 +0000
Message-ID: <398099.patch.d05964a4f8cf@nixpkgs.nixlore.dev>
In-Reply-To: <398099@nixpkgs.nixlore.dev>
References: <398099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398099/commits/d05964a4f8cf5cab37197d71f501e6bf51c9f9bd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/inducer/islpy/compare/refs/tags/v2025.1.2...refs/tags/v2025.1.3

Changelog: https://github.com/inducer/islpy/releases/tag/v2025.1.3
---
 pkgs/development/python-modules/islpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/islpy/default.nix b/pkgs/development/python-modules/islpy/default.nix
index f93936879ef9..8738fc22e1f5 100644
--- a/pkgs/development/python-modules/islpy/default.nix
+++ b/pkgs/development/python-modules/islpy/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "islpy";
-  version = "2025.1.2";
+  version = "2025.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "inducer";
     repo = "islpy";
     tag = "v${version}";
-    hash = "sha256-F+qF/pX/1rFZiDVK71FYNatWuVkcvl62+EriTHzAfHw=";
+    hash = "sha256-3HUfr0W5X8HaViUD0kpKbdxTTRS/TW6PvAGl8vr03XU=";
   };
 
   build-system = [
