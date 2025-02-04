From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.unblob-native: 0.1.5 -> 0.1.6
Date: Tue, 04 Feb 2025 18:49:43 +0000
Message-ID: <379396.patch.0eb4c598efba@nixpkgs.nixlore.dev>
In-Reply-To: <379396@nixpkgs.nixlore.dev>
References: <379396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379396/commits/0eb4c598efba00360a478d8ef522d5ffe9ea9a01
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/unblob-native/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/unblob-native/default.nix b/pkgs/development/python-modules/unblob-native/default.nix
index df754d7b3888..ac1f7035ac31 100644
--- a/pkgs/development/python-modules/unblob-native/default.nix
+++ b/pkgs/development/python-modules/unblob-native/default.nix
@@ -10,19 +10,19 @@
 
 buildPythonPackage rec {
   pname = "unblob-native";
-  version = "0.1.5";
+  version = "0.1.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "onekey-sec";
     repo = "unblob-native";
     tag = "v${version}";
-    hash = "sha256-jpaBxKuQNfU0I3kCs67mM5dzGURSSHvqymhk43P7xXk=";
+    hash = "sha256-11eMU7eplvZS1OS34fhbD8g1dOwOUCc8Xk1dEZI8dyU=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-K2QTf4OlP4AH2JJiJ6r8PRkInSOQdIBQcSvY5tWr4mw=";
+    hash = "sha256-NjyxAZH4A46llIjEQO0X+IiwpS74RPY9wLujsDr7OxA=";
   };
 
   nativeBuildInputs = with rustPlatform; [
