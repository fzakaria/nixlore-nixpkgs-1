From: "annalee" <168274788+annaleeleaves@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.python3-gnutls: 3.1.9 -> 3.1.10
Date: Sat, 11 May 2024 02:23:01 +0000
Message-ID: <310725.patch.fe8fac541d2b@nixpkgs.nixlore.dev>
In-Reply-To: <310725@nixpkgs.nixlore.dev>
References: <310725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310725/commits/fe8fac541d2be5e86b79bc186b2de5e19a74dc81
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/AGProjects/python3-gnutls/releases/tag/release-3.1.10
---
 pkgs/development/python-modules/python3-gnutls/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python3-gnutls/default.nix b/pkgs/development/python-modules/python3-gnutls/default.nix
index abd08b9f55b1..6adaf3c03393 100644
--- a/pkgs/development/python-modules/python3-gnutls/default.nix
+++ b/pkgs/development/python-modules/python3-gnutls/default.nix
@@ -3,7 +3,7 @@
 
 buildPythonPackage rec {
   pname = "python3-gnutls";
-  version = "3.1.9";
+  version = "3.1.10";
   pyproject = true;
 
   disabled = !isPy3k;
@@ -11,8 +11,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "AGProjects";
     repo = "python3-gnutls";
-    rev = "324b78f7cd3d9fe58c89c7f0b2bf94199bd6a6e5"; # version not tagged
-    hash = "sha256-18T8bAHlNERHobsspUFvSC6ulN55nrFFb5aqNwU8T00=";
+    rev = "refs/tags/release-${version}";
+    hash = "sha256-AdFRF3ZlkkAoSm5rvf/09FSYIo7SsZ38sD2joOLyukA=";
   };
 
   nativeBuildInputs = [ setuptools ];
