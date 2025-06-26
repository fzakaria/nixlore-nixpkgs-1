From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-ruff: 0.4.1 -> 0.5
Date: Thu, 26 Jun 2025 10:07:03 +0000
Message-ID: <420184.patch.ea9a4ec86252@nixpkgs.nixlore.dev>
In-Reply-To: <420184@nixpkgs.nixlore.dev>
References: <420184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420184/commits/ea9a4ec86252191c459656fe8813ed85e7162716
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-ruff/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-ruff/default.nix b/pkgs/development/python-modules/pytest-ruff/default.nix
index e200d446385b..87335148514c 100644
--- a/pkgs/development/python-modules/pytest-ruff/default.nix
+++ b/pkgs/development/python-modules/pytest-ruff/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "pytest-ruff";
-  version = "0.4.1";
+  version = "0.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "businho";
     repo = "pytest-ruff";
     tag = "v${version}";
-    hash = "sha256-Ol+W5mDGMCwptuBa0b+Plkm64UUBf9bmr9YBo8g93Ok=";
+    hash = "sha256-fwtubbTRvPMSGhylP3H5zhIwHdeWeTbvxZY5doM+tvw=";
   };
 
   build-system = [
@@ -48,7 +48,7 @@ buildPythonPackage rec {
   meta = {
     description = "A pytest plugin to run ruff";
     homepage = "https://github.com/businho/pytest-ruff";
-    changelog = "https://github.com/businho/pytest-ruff/releases/tag/v${version}";
+    changelog = "https://github.com/businho/pytest-ruff/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ baloo ];
   };
