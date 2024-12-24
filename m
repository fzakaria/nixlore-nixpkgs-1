From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] darktable: 5.0.0 -> 5.1.0
Date: Tue, 24 Dec 2024 02:26:04 +0000
Message-ID: <367780.patch.212ef1814d34@nixpkgs.nixlore.dev>
In-Reply-To: <367780@nixpkgs.nixlore.dev>
References: <367780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367780/commits/212ef1814d3420e2e8121e511a16913dba1aa013
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/da/darktable/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
index aecf0fd12ec2..dbc8c4a49f32 100644
--- a/pkgs/by-name/da/darktable/package.nix
+++ b/pkgs/by-name/da/darktable/package.nix
@@ -66,7 +66,7 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "5.0.0";
+  version = "5.1.0";
   pname = "darktable";
 
   src = fetchFromGitHub {
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
     repo = "darktable";
     tag = "release-${version}";
     fetchSubmodules = true;
-    hash = "sha256-PjNqZDFrdYzXSiZ9kTLtZSq+vFuqbFQzduDVMrFtzE0=";
+    hash = "sha256-cK881s0pW7VNTzHCem5BuPMpcwG61DWipTQQqohF0P8=";
   };
 
   nativeBuildInputs = [
