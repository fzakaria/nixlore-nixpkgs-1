From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gnome-secrets: 11.0 -> 11.1.1
Date: Thu, 10 Apr 2025 15:52:33 +0000
Message-ID: <397715.patch.f9d3ecc26964@nixpkgs.nixlore.dev>
In-Reply-To: <397715@nixpkgs.nixlore.dev>
References: <397715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397715/commits/f9d3ecc269647398e24949c6789fef901bc47cd6
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.gnome.org/World/secrets/-/compare/refs/tags/11.0...11.1.1

Changelog: https://gitlab.gnome.org/World/secrets/-/releases/11.1.1
---
 pkgs/by-name/gn/gnome-secrets/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-secrets/package.nix b/pkgs/by-name/gn/gnome-secrets/package.nix
index c30e21b7d097..b13fcc3a646a 100644
--- a/pkgs/by-name/gn/gnome-secrets/package.nix
+++ b/pkgs/by-name/gn/gnome-secrets/package.nix
@@ -19,7 +19,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "gnome-secrets";
-  version = "11.0";
+  version = "11.1.1";
   pyproject = false;
 
   src = fetchFromGitLab {
@@ -27,7 +27,7 @@ python3Packages.buildPythonApplication rec {
     owner = "World";
     repo = "secrets";
     tag = version;
-    hash = "sha256-FGSRxujj4CfWxVIEkXvu/gJvtJ7F8t1nQZxqD8EwwCg=";
+    hash = "sha256-w2sOSHMfnB6JxSzQbZAmaeRKY3ywF7hyfiIsjn8KEtI=";
   };
 
   nativeBuildInputs = [
