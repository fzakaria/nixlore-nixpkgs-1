From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.survey: allow check phase
Date: Mon, 05 May 2025 10:30:52 +0000
Message-ID: <404334.patch.0bdf8304f3c3@nixpkgs.nixlore.dev>
In-Reply-To: <404334@nixpkgs.nixlore.dev>
References: <404334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404334/commits/0bdf8304f3c34d549585233da7fef1863370be29
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/survey/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/survey/default.nix b/pkgs/development/python-modules/survey/default.nix
index 2e264d7756f0..9ad94c93ebd7 100644
--- a/pkgs/development/python-modules/survey/default.nix
+++ b/pkgs/development/python-modules/survey/default.nix
@@ -24,7 +24,6 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
-  doCheck = false;
   pythonImportsCheck = [ "survey" ];
 
   meta = with lib; {
