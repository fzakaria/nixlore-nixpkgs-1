From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exo: 0-unstable-2024-10-03 -> 0-unstable-2024-10-06
Date: Sun, 06 Oct 2024 08:19:55 +0000
Message-ID: <346818.patch.a61e21f5e964@nixpkgs.nixlore.dev>
In-Reply-To: <346818@nixpkgs.nixlore.dev>
References: <346818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346818/commits/a61e21f5e964851a9b9b7005be749aaa916d991e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exo/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ex/exo/package.nix b/pkgs/by-name/ex/exo/package.nix
index a58e248c2d76..1880b3386ea2 100644
--- a/pkgs/by-name/ex/exo/package.nix
+++ b/pkgs/by-name/ex/exo/package.nix
@@ -6,14 +6,14 @@
 }:
 python3Packages.buildPythonApplication {
   pname = "exo";
-  version = "0-unstable-2024-10-03";
+  version = "0-unstable-2024-10-06";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "exo-explore";
     repo = "exo";
-    rev = "2b9dec20eb25f8708455e13eabc744d653b7a286";
-    hash = "sha256-Iz65bs/ntTrxcifrPemAlK8zVjbwQfXsnUlcE1r4E/A=";
+    rev = "7b2a523fd1e5f1281d89bc1f664a29dc2003b787";
+    hash = "sha256-o4tNbU9oa7WsAQ6eiTHqQVhliXbG/Y8d7PeH2TTWgGk=";
   };
 
   build-system = with python3Packages; [ setuptools ];
@@ -34,11 +34,11 @@ python3Packages.buildPythonApplication {
     jinja2
     netifaces
     numpy
+    nvidia-ml-py
     pillow
     prometheus-client
     protobuf
     psutil
-    pynvml
     requests
     rich
     safetensors
