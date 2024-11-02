From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.diffenator2: relax dep
Date: Sat, 02 Nov 2024 00:37:16 +0000
Message-ID: <353032.patch.7e8f6d46521c@nixpkgs.nixlore.dev>
In-Reply-To: <353032@nixpkgs.nixlore.dev>
References: <353032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353032/commits/7e8f6d46521c0b34b8585c1a7e17583882dfa990
X-GitHub-Login: jopejoe1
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
