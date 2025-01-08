From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadow: 4.17.0 -> 4.17.1
Date: Wed, 08 Jan 2025 06:39:37 +0000
Message-ID: <372043.patch.0db13754d92d@nixpkgs.nixlore.dev>
In-Reply-To: <372043@nixpkgs.nixlore.dev>
References: <372043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372043/commits/0db13754d92d69b0acd067be3d26f982c4a30018
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/shadow-maint/shadow/releases/tag/4.17.1
---
 pkgs/by-name/sh/shadow/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shadow/package.nix b/pkgs/by-name/sh/shadow/package.nix
index 7ae42f4015cb..290619bcb522 100644
--- a/pkgs/by-name/sh/shadow/package.nix
+++ b/pkgs/by-name/sh/shadow/package.nix
@@ -18,13 +18,13 @@ in
 
 stdenv.mkDerivation rec {
   pname = "shadow";
-  version = "4.17.0";
+  version = "4.17.1";
 
   src = fetchFromGitHub {
     owner = "shadow-maint";
     repo = pname;
     rev = version;
-    hash = "sha256-/Uqxs8tCmMOH/EoBBhDUplugAbPE/PKc+3misu+lmX8=";
+    hash = "sha256-TlVPrFGv+v5qeTIpqcd/lSrgJZa0xHV/wwBGoGfhn20=";
   };
 
   outputs = [ "out" "su" "dev" "man" ];
