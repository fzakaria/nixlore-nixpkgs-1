From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/40] python312Packages.stups-fullstop: pytest-cov -> pytest-cov-stub
Date: Thu, 17 Oct 2024 16:40:59 +0000
Message-ID: <349324.patch.2b8b58d8de55@nixpkgs.nixlore.dev>
In-Reply-To: <349324@nixpkgs.nixlore.dev>
References: <349324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349324/commits/2b8b58d8de5552a4b0d4f34e1c54a3d22f780229
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stups-fullstop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stups-fullstop/default.nix b/pkgs/development/python-modules/stups-fullstop/default.nix
index 494c8ecf1e9e..a2662d754c55 100644
--- a/pkgs/development/python-modules/stups-fullstop/default.nix
+++ b/pkgs/development/python-modules/stups-fullstop/default.nix
@@ -7,7 +7,7 @@
   stups-cli-support,
   stups-zign,
   pytest,
-  pytest-cov,
+  pytest-cov-stub,
   isPy3k,
 }:
 
@@ -36,7 +36,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytest
-    pytest-cov
+    pytest-cov-stub
   ];
 
   meta = with lib; {
