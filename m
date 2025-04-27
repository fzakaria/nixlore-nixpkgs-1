From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] python313Packages.bilibili-api-python: unbreak with pythonRelaxDeps
Date: Sun, 27 Apr 2025 01:36:50 +0000
Message-ID: <402181.patch.d25122265339@nixpkgs.nixlore.dev>
In-Reply-To: <402181@nixpkgs.nixlore.dev>
References: <402181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402181/commits/d251222653394ff8a64ce8b285883d7033d793d2
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bilibili-api-python/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/bilibili-api-python/default.nix b/pkgs/development/python-modules/bilibili-api-python/default.nix
index 79d7854d1edb..1f524dab9ce5 100644
--- a/pkgs/development/python-modules/bilibili-api-python/default.nix
+++ b/pkgs/development/python-modules/bilibili-api-python/default.nix
@@ -37,6 +37,7 @@ buildPythonPackage rec {
   pythonRelaxDeps = [
     "beautifulsoup4"
     "lxml"
+    "pillow"
   ];
 
   build-system = [
