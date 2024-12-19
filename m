From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.flexparser: 0.3.1 -> 0.4
Date: Thu, 19 Dec 2024 09:19:14 +0000
Message-ID: <366472.patch.a5616c9942b7@nixpkgs.nixlore.dev>
In-Reply-To: <366472@nixpkgs.nixlore.dev>
References: <366472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366472/commits/a5616c9942b7f03e1af43809a0747c6635766264
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hgrecco/flexparser/compare/0.3.1...0.4

Changelog: https://github.com/hgrecco/flexparser/blob/0.4/CHANGES
---
 pkgs/development/python-modules/flexparser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flexparser/default.nix b/pkgs/development/python-modules/flexparser/default.nix
index 60ab74a5546e..397bb87933a1 100644
--- a/pkgs/development/python-modules/flexparser/default.nix
+++ b/pkgs/development/python-modules/flexparser/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "flexparser";
-  version = "0.3.1";
+  version = "0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hgrecco";
     repo = "flexparser";
     rev = version;
-    hash = "sha256-9ImG8uh1SZ+pAbqzWBkTVn+3EBAGzzdP8vqqP59IgIw=";
+    hash = "sha256-0Ocp4GsrnzkpSqnP+AK5OxJ3KyUf5Uc6CegDXpRYRqo=";
   };
 
   nativeBuildInputs = [
