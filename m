From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mautrix: 0.20.4 -> 0.20.6
Date: Tue, 23 Jul 2024 20:12:54 +0000
Message-ID: <329497.patch.448dea1cc740@nixpkgs.nixlore.dev>
In-Reply-To: <329497@nixpkgs.nixlore.dev>
References: <329497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329497/commits/448dea1cc740fbf36807bc5b7dbfc290d6674917
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mautrix/python/compare/refs/tags/v0.20.4...v0.20.6

Changelog: https://github.com/mautrix/python/releases/tag/v0.20.6
(cherry picked from commit 90e99f54dc24457b43fd178492a52bf9e4d702e2)
---
 pkgs/development/python-modules/mautrix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mautrix/default.nix b/pkgs/development/python-modules/mautrix/default.nix
index fc2bb57ced92..9895f6417184 100644
--- a/pkgs/development/python-modules/mautrix/default.nix
+++ b/pkgs/development/python-modules/mautrix/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "mautrix";
-  version = "0.20.4";
+  version = "0.20.6";
   format = "setuptools";
 
   disabled = pythonOlder "3.10";
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     owner = "mautrix";
     repo = "python";
     rev = "refs/tags/v${version}";
-    hash = "sha256-A9d/r4Caeo4tO82/MMXgU5xKvXRDnK0iQUm8AFhDPLM=";
+    hash = "sha256-g6y2u3ipSp5HoakHqd/ryPlyA+kR7zO6uY4AqfqbwiE=";
   };
 
   propagatedBuildInputs = [
