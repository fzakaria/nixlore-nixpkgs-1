From: =?utf-8?q?Viorel-C=C4=83t=C4=83lin_R=C4=83pi=C8=9Beanu?= <rapiteanu.catalin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wikitextparser: 0.55.13 -> 0.56.2
Date: Sun, 15 Sep 2024 12:06:26 +0000
Message-ID: <342050.patch.af2be5c7e682@nixpkgs.nixlore.dev>
In-Reply-To: <342050@nixpkgs.nixlore.dev>
References: <342050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342050/commits/af2be5c7e682d1fd6cf56c529cee676183736452
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bring the package to the latest released version.
---
 pkgs/development/python-modules/wikitextparser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wikitextparser/default.nix b/pkgs/development/python-modules/wikitextparser/default.nix
index df3ecfa5e2dc..1b5fe1da7e3a 100644
--- a/pkgs/development/python-modules/wikitextparser/default.nix
+++ b/pkgs/development/python-modules/wikitextparser/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "wikitextparser";
-  version = "0.55.13";
+  version = "0.56.2";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "5j9";
     repo = "wikitextparser";
     rev = "v${version}";
-    hash = "sha256-qLctOX0BsKAn2JzfmV2sTLJ/KcNfaJFAjOB3pxd5LQI=";
+    hash = "sha256-g0Hvxw8evmCebM2joGT7XMnakVjDG74VJmZhlvUiQMU=";
   };
 
   nativeBuildInputs = [ setuptools ];
