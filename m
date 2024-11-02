From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.diffenator2: relax youseedee
Date: Sat, 02 Nov 2024 10:52:32 +0000
Message-ID: <353085.patch.c3be898d34cb@nixpkgs.nixlore.dev>
In-Reply-To: <353085@nixpkgs.nixlore.dev>
References: <353085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353085/commits/c3be898d34cb93ab8b019cd0fdfeb2a691ea20dc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/diffenator2/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/diffenator2/default.nix b/pkgs/development/python-modules/diffenator2/default.nix
index 5dc3bbd3554a..111cf8aa2a83 100644
--- a/pkgs/development/python-modules/diffenator2/default.nix
+++ b/pkgs/development/python-modules/diffenator2/default.nix
@@ -42,6 +42,7 @@ buildPythonPackage rec {
   pythonRelaxDeps = [
     "protobuf"
     "python-bidi"
+    "youseedee"
   ];
 
   build-system = [
