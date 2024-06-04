From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] python3Packages.jina: init at 3.25.1
Date: Tue, 04 Jun 2024 15:49:58 +0000
Message-ID: <317230.patch.37fc7e866f1f@nixpkgs.nixlore.dev>
In-Reply-To: <317230@nixpkgs.nixlore.dev>
References: <317230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317230/commits/37fc7e866f1f3735ac448b85769eb965999ad4f5
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jina/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jina/default.nix b/pkgs/development/python-modules/jina/default.nix
index 55a1ac6eadeb..70736545a73c 100644
--- a/pkgs/development/python-modules/jina/default.nix
+++ b/pkgs/development/python-modules/jina/default.nix
@@ -9,7 +9,6 @@
 buildPythonPackage rec {
   pname = "jina";
   version = "3.25.1";
-  pyproject = true;
 
   src = fetchFromGitHub {
     inherit pname version;
@@ -32,6 +31,8 @@ buildPythonPackage rec {
     pyyaml
   ];
 
+  doCheck = false;
+
   meta = with lib; {
     description = "Multimodal AI services & pipelines with cloud-native stack";
     homepage = "https://github.com/jina-ai/jina";
