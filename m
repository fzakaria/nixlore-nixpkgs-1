From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neatvnc: use clickable meta.homepage link, replace pname with string
Date: Tue, 05 Nov 2024 15:26:25 +0000
Message-ID: <353859.patch.0044a23026da@nixpkgs.nixlore.dev>
In-Reply-To: <353859@nixpkgs.nixlore.dev>
References: <353859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353859/commits/0044a23026daed7a1b5ee4658d35c1427f57da6c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/neatvnc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/neatvnc/default.nix b/pkgs/development/libraries/neatvnc/default.nix
index bb42421c96d8..29f2186ec54c 100644
--- a/pkgs/development/libraries/neatvnc/default.nix
+++ b/pkgs/development/libraries/neatvnc/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "any1";
-    repo = pname;
+    repo = "neatvnc";
     rev = "v${version}";
     hash = "sha256-2gPDcFcu1kGIDubguL38Z0K+k7WGFf7DX8yZteedcNg=";
   };
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
       - Clean interface
       - Interoperability with the Freedesktop.org ecosystem
     '';
-    inherit (src.meta) homepage;
+    homepage = "https://github.com/any1/neatvnc";
     changelog = "https://github.com/any1/neatvnc/releases/tag/v${version}";
     license = licenses.isc;
     platforms = platforms.linux;
