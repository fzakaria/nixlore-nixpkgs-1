From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] python3Packages.yamale: 5.3.0 -> 6.0.0
Date: Mon, 27 Jan 2025 09:03:00 +0000
Message-ID: <377253.patch.a0c1ae469ee0@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/a0c1ae469ee0dbb276c5060e5630f9d66f4af187
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/23andMe/Yamale/releases/tag/6.0.0
---
 pkgs/development/python-modules/yamale/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/yamale/default.nix b/pkgs/development/python-modules/yamale/default.nix
index b7dc2eda8bca..6f386f1ccec5 100644
--- a/pkgs/development/python-modules/yamale/default.nix
+++ b/pkgs/development/python-modules/yamale/default.nix
@@ -40,7 +40,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Schema and validator for YAML";
     homepage = "https://github.com/23andMe/Yamale";
-    changelog = "https://github.com/23andMe/Yamale/releases/tag/${version}";
+    changelog = "https://github.com/23andMe/Yamale/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ rtburns-jpl ];
     mainProgram = "yamale";
