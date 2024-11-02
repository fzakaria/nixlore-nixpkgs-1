From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.upass: 0.2.1 -> 0.3.0
Date: Sat, 02 Nov 2024 15:26:22 +0000
Message-ID: <353149.patch.fd7b9a397817@nixpkgs.nixlore.dev>
In-Reply-To: <353149@nixpkgs.nixlore.dev>
References: <353149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353149/commits/fd7b9a397817dac74f278f7683a22d5b8e99d118
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Kwpolska/upass/compare/v0.2.1...v0.3.0
---
 pkgs/development/python-modules/upass/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/upass/default.nix b/pkgs/development/python-modules/upass/default.nix
index 7e82256d3917..217f09035f1b 100644
--- a/pkgs/development/python-modules/upass/default.nix
+++ b/pkgs/development/python-modules/upass/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "upass";
-  version = "0.2.1";
+  version = "0.3.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "Kwpolska";
     repo = "upass";
     rev = "v${version}";
-    sha256 = "0bgplq07dmlld3lp6jag1w055glqislfgwwq2k7cb2bzjgvysdnj";
+    sha256 = "sha256-IlNqPmDaRZ3yRV8O6YKjQkZ3fKNcFgzJHtIX0ADrOyU=";
   };
 
   propagatedBuildInputs = [
