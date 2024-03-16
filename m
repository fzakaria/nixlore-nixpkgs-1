From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nimPackages.getdns: rename to getdns-nim
Date: Sat, 16 Mar 2024 10:57:59 +0000
Message-ID: <296389.patch.7a7695066a2a@nixpkgs.nixlore.dev>
In-Reply-To: <296389@nixpkgs.nixlore.dev>
References: <296389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296389/commits/7a7695066a2a413e9db71187d05aff40b4b95f2e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Repology is confusing this bindings libary with the implementation.
---
 pkgs/development/nim-packages/getdns/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/nim-packages/getdns/default.nix b/pkgs/development/nim-packages/getdns/default.nix
index 7d85077d7e8a..9669124d5f9d 100644
--- a/pkgs/development/nim-packages/getdns/default.nix
+++ b/pkgs/development/nim-packages/getdns/default.nix
@@ -1,11 +1,11 @@
 { lib, buildNimPackage, fetchFromSourcehut, pkg-config, getdns }:
 
 buildNimPackage rec {
-  pname = "getdns";
+  pname = "getdns-nim";
   version = "20221222";
   src = fetchFromSourcehut {
     owner = "~ehmry";
-    repo = pname + "-nim";
+    repo = pname;
     rev = version;
     hash = "sha256-y7yzY1PcodIK2kC9409FuTpLn0TsWHGiEPnrULrob+k=";
   };
