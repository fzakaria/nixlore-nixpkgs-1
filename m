From: "SumitKumar-17" <sumitkumar@kgpian.iitkgp.ac.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librepcb: 1.2.0 -> 1.3.0
Date: Fri, 09 May 2025 11:19:54 +0000
Message-ID: <405546.patch.c972e144d231@nixpkgs.nixlore.dev>
In-Reply-To: <405546@nixpkgs.nixlore.dev>
References: <405546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405546/commits/c972e144d2315c39bd2416711e861966af219090
X-GitHub-Login: SumitKumar-17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update LibrePCB to the latest version with improvements including:
- Enhanced 3D viewer
- Improved project library updates
- New preferences dialog
- Support for QR codes
- Various UI improvements and bug fixes

Resolves #404910

formatting
---
 pkgs/applications/science/electronics/librepcb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/electronics/librepcb/default.nix b/pkgs/applications/science/electronics/librepcb/default.nix
index ef645d36b079..0cac2ae5653f 100644
--- a/pkgs/applications/science/electronics/librepcb/default.nix
+++ b/pkgs/applications/science/electronics/librepcb/default.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation rec {
   pname = "librepcb";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = version;
-    hash = "sha256-/Hw7ZTv2CbDcKuyI27wC46IxCcTnrXDS/Mf7csUTc7w=";
+    hash = "sha256-DUC07FcXujrrkxcMqbpZbpw9emJZfXfU606J1JEKJKg=";
     fetchSubmodules = true;
   };
 
