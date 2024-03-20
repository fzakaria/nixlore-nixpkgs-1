From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boinc: 7.24.3 -> 8.0.0
Date: Wed, 20 Mar 2024 22:36:13 +0000
Message-ID: <297555.patch.bbead40e0c84@nixpkgs.nixlore.dev>
In-Reply-To: <297555@nixpkgs.nixlore.dev>
References: <297555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297555/commits/bbead40e0c84b29cb1c2418d74456047b7c23943
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/BOINC/boinc/releases/tag/client_release/8.0/8.0.0
---
 pkgs/applications/science/misc/boinc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/misc/boinc/default.nix b/pkgs/applications/science/misc/boinc/default.nix
index b2a76f5fb252..bfab92b42483 100644
--- a/pkgs/applications/science/misc/boinc/default.nix
+++ b/pkgs/applications/science/misc/boinc/default.nix
@@ -27,14 +27,14 @@
 
 stdenv.mkDerivation rec {
   pname = "boinc";
-  version = "7.24.3";
+  version = "8.0.0";
 
   src = fetchFromGitHub {
     name = "${pname}-${version}-src";
     owner = "BOINC";
     repo = "boinc";
     rev = "client_release/${lib.versions.majorMinor version}/${version}";
-    hash = "sha256-0gyCO5t8t0SbOCBClVVu+C2VpBlxsnoRHBRYgI8nNO4=";
+    hash = "sha256-SfJK5H4V3KbQp5SQd+jVOR5gLDH+nP54wUMMzMJyrds=";
   };
 
   nativeBuildInputs = [ libtool automake autoconf m4 pkg-config ];
