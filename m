From: "DJE98" <dennis@eisermann.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Format nix file
Date: Sat, 26 Oct 2024 12:38:22 +0000
Message-ID: <351426.patch.b24cccda9a21@nixpkgs.nixlore.dev>
In-Reply-To: <351426@nixpkgs.nixlore.dev>
References: <351426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351426/commits/b24cccda9a213e2c25220148f0eda4d4e87ef930
X-GitHub-Login: DJE98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/llm/fabric-ai/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/llm/fabric-ai/default.nix b/pkgs/tools/llm/fabric-ai/default.nix
index 838f681fffbb..e32e76b1e794 100644
--- a/pkgs/tools/llm/fabric-ai/default.nix
+++ b/pkgs/tools/llm/fabric-ai/default.nix
@@ -1,4 +1,6 @@
-{ pkgs ? import <nixpkgs> {} }:
+{
+  pkgs ? import <nixpkgs> { },
+}:
 
 pkgs.buildGoModule {
   pname = "fabric-ai";
@@ -11,7 +13,7 @@ pkgs.buildGoModule {
     sha256 = "sha256-fPg7D7Ar543SjQ/f/HpyBbZx+sVcSbcHezUFY7q/iVs=";
   };
 
-  vendorHash ="sha256-/nQj0T52xT3MGyM7hsPvvncXlZWjbjA2NBCisidgoWY=";
+  vendorHash = "sha256-/nQj0T52xT3MGyM7hsPvvncXlZWjbjA2NBCisidgoWY=";
 
   meta = with pkgs.lib; {
     description = "An open-source framework for augmenting humans using AI";
@@ -21,4 +23,3 @@ pkgs.buildGoModule {
     maintainers = [ "DJE98" ];
   };
 }
-
