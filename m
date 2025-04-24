From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plover.dev: 4.0.0.dev10 -> 4.0.1
Date: Thu, 24 Apr 2025 22:49:48 +0000
Message-ID: <401578.patch.81387e2a7020@nixpkgs.nixlore.dev>
In-Reply-To: <401578@nixpkgs.nixlore.dev>
References: <401578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401578/commits/81387e2a7020553d5750991be57ee34d73021bf9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/plover/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
index 89c32a27b7ce..1cf6f97e28f9 100644
--- a/pkgs/applications/misc/plover/default.nix
+++ b/pkgs/applications/misc/plover/default.nix
@@ -13,7 +13,7 @@
     with python3Packages;
     mkDerivationWith buildPythonPackage rec {
       pname = "plover";
-      version = "4.0.0.dev10";
+      version = "4.0.1";
 
       meta = with lib; {
         broken = stdenv.hostPlatform.isDarwin;
@@ -28,8 +28,8 @@
       src = fetchFromGitHub {
         owner = "openstenoproject";
         repo = "plover";
-        rev = "v${version}";
-        sha256 = "sha256-oJ7+R3ZWhUbNTTAw1AfMg2ur8vW1XEbsa5FgSTam1Ns=";
+        tag = "v${version}";
+        sha256 = "sha256-khi33oWBUqFhO0+JJ25Q4ctQU01y/lTRBYJtHKjOJU4=";
       };
 
       # I'm not sure why we don't find PyQt5 here but there's a similar
