From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] zotify: drop pythonRelaxDepsHook
Date: Sat, 14 Sep 2024 14:04:31 +0000
Message-ID: <341842.patch.acc67601d91d@nixpkgs.nixlore.dev>
In-Reply-To: <341842@nixpkgs.nixlore.dev>
References: <341842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341842/commits/acc67601d91d0af571f887f2371ec35aeaa4bb0d
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zotify/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/zo/zotify/package.nix b/pkgs/by-name/zo/zotify/package.nix
index d5250b780a42..c6704ab2e53a 100644
--- a/pkgs/by-name/zo/zotify/package.nix
+++ b/pkgs/by-name/zo/zotify/package.nix
@@ -20,8 +20,6 @@ python3Packages.buildPythonApplication rec {
 
   build-system = [ python3Packages.setuptools ];
 
-  nativeBuildInputs = [ python3Packages.pythonRelaxDepsHook ];
-
   pythonRelaxDeps = [ "protobuf" ];
 
   dependencies = with python3Packages; [
