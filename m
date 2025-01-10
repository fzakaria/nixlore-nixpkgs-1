From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.ptest: 1.7.4 -> 2.0.3
Date: Fri, 10 Jan 2025 14:41:11 +0000
Message-ID: <372669.patch.7e5d45513255@nixpkgs.nixlore.dev>
In-Reply-To: <372669@nixpkgs.nixlore.dev>
References: <372669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372669/commits/7e5d45513255dec33a7c59f5c65a4bf00834025e
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ptest/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ptest/default.nix b/pkgs/development/python-modules/ptest/default.nix
index e7bc6618d867..d7de0c6ecb04 100644
--- a/pkgs/development/python-modules/ptest/default.nix
+++ b/pkgs/development/python-modules/ptest/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "ptest";
-  version = "1.7.4";
+  version = "2.0.3";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "KarlGong";
-    repo = pname;
-    rev = version + "-release";
-    sha256 = "0v1zpfjagjlvdmgv6d502nmb7s996wadvpzg93i651s64rrlwq4s";
+    repo = "ptest";
+    tag = "${version}-release";
+    hash = "sha256-lmiBqFWGfYdsBXCh6dQ9xed+HhpP6PWa9Csr68GtLxs=";
   };
 
   passthru.updateScript = nix-update-script {
