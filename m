From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.botorch: fix: "dependenciess" typo
Date: Sat, 27 Jul 2024 14:16:46 +0000
Message-ID: <330427.patch.dd08c5a90e64@nixpkgs.nixlore.dev>
In-Reply-To: <330427@nixpkgs.nixlore.dev>
References: <330427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330427/commits/dd08c5a90e6483ccca2c8533b1c35b48e26ce725
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/botorch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/botorch/default.nix b/pkgs/development/python-modules/botorch/default.nix
index 06f0922af4b1..9a5d003475aa 100644
--- a/pkgs/development/python-modules/botorch/default.nix
+++ b/pkgs/development/python-modules/botorch/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     wheel
   ];
 
-  dependenciess = [
+  dependencies = [
     gpytorch
     linear-operator
     multipledispatch
