From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.arviz: 0.20.0 -> 0.21.0
Date: Thu, 06 Mar 2025 16:20:33 +0000
Message-ID: <387632.patch.d7c76ba27833@nixpkgs.nixlore.dev>
In-Reply-To: <387632@nixpkgs.nixlore.dev>
References: <387632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387632/commits/d7c76ba27833ef90e4169873187a984e3ebbbe59
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/arviz-devs/arviz/compare/refs/tags/v0.20.0...v0.21.0

Changelog: https://github.com/arviz-devs/arviz/blob/v0.21.0/CHANGELOG.md
---
 pkgs/development/python-modules/arviz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/arviz/default.nix b/pkgs/development/python-modules/arviz/default.nix
index e7c98a11919d..642973dd8c30 100644
--- a/pkgs/development/python-modules/arviz/default.nix
+++ b/pkgs/development/python-modules/arviz/default.nix
@@ -39,14 +39,14 @@
 
 buildPythonPackage rec {
   pname = "arviz";
-  version = "0.20.0";
+  version = "0.21.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "arviz-devs";
     repo = "arviz";
     tag = "v${version}";
-    hash = "sha256-6toqOGwk8YbatfiDCTEG4r0z3zZAA8zcNVZJqqssYrY=";
+    hash = "sha256-rrOvdyZE0wo3iiiQ2hHklAtLU38mXs3hLsb+Fwy9eAk=";
   };
 
   build-system = [
