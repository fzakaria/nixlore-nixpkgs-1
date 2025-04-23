From: "Maxwell L-T" <maxwell.lt@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python313Packages.rich: 13.9.4 -> 14.0.0"
Date: Wed, 23 Apr 2025 01:34:33 +0000
Message-ID: <400983.patch.f11db086da4e@nixpkgs.nixlore.dev>
In-Reply-To: <400983@nixpkgs.nixlore.dev>
References: <400983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400983/commits/f11db086da4e47ef8dc940766ffcbc037a1ee0a0
X-GitHub-Login: Maxwell-lt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 6c22a1c2f187b1d6fdfcdb9104aa9b8a3c8e312b.
---
 pkgs/development/python-modules/rich/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rich/default.nix b/pkgs/development/python-modules/rich/default.nix
index e0c594822a0b..db724590c866 100644
--- a/pkgs/development/python-modules/rich/default.nix
+++ b/pkgs/development/python-modules/rich/default.nix
@@ -29,7 +29,7 @@
 
 buildPythonPackage rec {
   pname = "rich";
-  version = "14.0.0";
+  version = "13.9.4";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -38,7 +38,7 @@ buildPythonPackage rec {
     owner = "Textualize";
     repo = "rich";
     tag = "v${version}";
-    hash = "sha256-gnKzb4lw4zgepTfJahHnpw2/vcg8o1kv8KfeVDSHcQI=";
+    hash = "sha256-Zaop9zR+Sz9lMQjQP1ddJSid5jEmf0tQYuTeLuWNGA8=";
   };
 
   build-system = [ poetry-core ];
