From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eddy: 3.7 -> 3.7.1
Date: Thu, 26 Jun 2025 20:54:24 +0000
Message-ID: <420336.patch.3681b7232ba8@nixpkgs.nixlore.dev>
In-Reply-To: <420336@nixpkgs.nixlore.dev>
References: <420336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420336/commits/3681b7232ba80ed63b7f335dbf60da9abb48f08b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eddy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/eddy/package.nix b/pkgs/by-name/ed/eddy/package.nix
index 857c321f8075..99d62182a20f 100644
--- a/pkgs/by-name/ed/eddy/package.nix
+++ b/pkgs/by-name/ed/eddy/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "eddy";
-  version = "3.7";
+  version = "3.7.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "obdasystems";
     repo = pname;
     tag = "v${version}";
-    sha256 = "sha256-ywAxlXuKoTXfJSzSsvVXxhycVEklIPQfUogs8QJ8DGQ=";
+    sha256 = "sha256-K8yd7A4D1LAgwuaJvxdF0oqACuMxX/CZ6yKbR7D+uEQ=";
   };
 
   propagatedBuildInputs = [
