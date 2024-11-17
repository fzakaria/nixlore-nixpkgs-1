From: "James Atkins" <james@jamesatkins.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Bump mpm to 2024.4
Date: Sun, 17 Nov 2024 23:12:05 +0000
Message-ID: <356831.patch.379b95c5f3fc@nixpkgs.nixlore.dev>
In-Reply-To: <356831@nixpkgs.nixlore.dev>
References: <356831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356831/commits/379b95c5f3fc57a809be137795748bc1d7e81fcf
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/matlab/mpm.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/math/matlab/mpm.nix b/pkgs/applications/science/math/matlab/mpm.nix
index a43e12ab1a5b..e65ba131c27a 100644
--- a/pkgs/applications/science/math/matlab/mpm.nix
+++ b/pkgs/applications/science/math/matlab/mpm.nix
@@ -7,7 +7,7 @@
 
 let
   pname = "mpm";
-  version = "2024.3";
+  version = "2024.4";
 
   mpm-bin = stdenvNoCC.mkDerivation {
     inherit pname version;
@@ -15,7 +15,7 @@ let
     src = fetchurl {
       # https://www.mathworks.com/mpm/glnxa64/mpm redirects to here
       url = "https://ssd.mathworks.com/supportfiles/downloads/mpm/${version}/glnxa64/mpm";
-      hash = "sha256-xDL6Xx/fQeqQMEMDv0+s6TSIjEdZO6yMYMhnAXU9JQ8=";
+      hash = "sha256-KEdIOGpvFJX7xfZ46lkXZAWFOQe13GtB4CmMkf+yZrY=";
       executable = true;
     };
     dontUnpack = true;
