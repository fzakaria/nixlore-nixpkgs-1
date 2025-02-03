From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.crate: remove standard comment
Date: Mon, 03 Feb 2025 12:16:28 +0000
Message-ID: <379085.patch.5e4fcd8b7e3c@nixpkgs.nixlore.dev>
In-Reply-To: <379085@nixpkgs.nixlore.dev>
References: <379085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379085/commits/5e4fcd8b7e3c010ae44bde18d7e904126160339b
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/crate/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/crate/default.nix b/pkgs/development/python-modules/crate/default.nix
index 4208ccb17ad2..bb5b3a39b7e6 100644
--- a/pkgs/development/python-modules/crate/default.nix
+++ b/pkgs/development/python-modules/crate/default.nix
@@ -24,7 +24,6 @@ buildPythonPackage rec {
 
   disabled = pythonOlder "3.7";
 
-  # pypi archive does not have tests
   src = fetchFromGitHub {
     owner = "crate";
     repo = "crate-python";
