From: "lap1nou" <lapinousexy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.certipy-ad: added setuptools in propagatedBuildInputs Added setuptools in propagatedBuildInputs in order for the tool to work in CLI mode.
Date: Sun, 03 Mar 2024 16:17:53 +0000
Message-ID: <293041.patch.7c80352a5875@nixpkgs.nixlore.dev>
In-Reply-To: <293041@nixpkgs.nixlore.dev>
References: <293041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293041/commits/7c80352a58753007f48d9c53f6f7a38b118492da
X-GitHub-Login: lap1nou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/certipy-ad/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/certipy-ad/default.nix b/pkgs/development/python-modules/certipy-ad/default.nix
index bccf5c066799..dd3b161caf5d 100644
--- a/pkgs/development/python-modules/certipy-ad/default.nix
+++ b/pkgs/development/python-modules/certipy-ad/default.nix
@@ -14,6 +14,7 @@
 , requests
 , requests-ntlm
 , unicrypto
+, setuptools
 }:
 
 buildPythonPackage rec {
@@ -49,6 +50,7 @@ buildPythonPackage rec {
     requests
     requests-ntlm
     unicrypto
+    setuptools
   ];
 
   # Project has no tests
