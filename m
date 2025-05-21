From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.lxmf: 0.6.3 -> 0.7.1
Date: Wed, 21 May 2025 14:35:27 +0000
Message-ID: <409437.patch.138bbbab9458@nixpkgs.nixlore.dev>
In-Reply-To: <409437@nixpkgs.nixlore.dev>
References: <409437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409437/commits/138bbbab9458f9580726c61fff91f9af1116cc46
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: markqvist/LXMF@refs/tags/0.6.3...refs/tags/0.7.1

Changelog: https://github.com/markqvist/LXMF/releases/tag/0.7.1
(cherry picked from commit 7dc9a256267d0314c857d2847d7bfb90d1e8b931)
---
 pkgs/development/python-modules/lxmf/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/lxmf/default.nix b/pkgs/development/python-modules/lxmf/default.nix
index c4c0ab1d8aba..c035dce634cb 100644
--- a/pkgs/development/python-modules/lxmf/default.nix
+++ b/pkgs/development/python-modules/lxmf/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "lxmf";
-  version = "0.6.3";
+  version = "0.7.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "markqvist";
     repo = "lxmf";
     tag = version;
-    hash = "sha256-HkWl0fHb+nmcH4uczUAbNyizm1nP8a7Mo3zUoN1FxTo=";
+    hash = "sha256-BSQhhjiZcu9xctEXKQ2Dr4GQNkX7DUIpsncG8zUO74Y=";
   };
 
   build-system = [ setuptools ];
@@ -34,7 +34,9 @@ buildPythonPackage rec {
     description = "Lightweight Extensible Message Format for Reticulum";
     homepage = "https://github.com/markqvist/lxmf";
     changelog = "https://github.com/markqvist/LXMF/releases/tag/${version}";
-    license = licenses.mit;
+    # Reticulum License
+    # https://github.com/markqvist/LXMF/blob/master/LICENSE
+    license = licenses.unfree;
     maintainers = with maintainers; [ fab ];
     mainProgram = "lxmd";
   };
