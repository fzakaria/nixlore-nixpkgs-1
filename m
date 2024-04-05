From: "Nikolai Schimke" <nikolais@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] has: update 1.4.0 -> 1.5.0
Date: Fri, 05 Apr 2024 06:53:46 +0000
Message-ID: <301742.patch.4f8798074765@nixpkgs.nixlore.dev>
In-Reply-To: <301742@nixpkgs.nixlore.dev>
References: <301742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301742/commits/4f8798074765d2fedba6108cce6b41051c88cfde
X-GitHub-Login: NikolaiSch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/has/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/has/default.nix b/pkgs/applications/misc/has/default.nix
index a18a996f92aa..6fa84195a2f0 100644
--- a/pkgs/applications/misc/has/default.nix
+++ b/pkgs/applications/misc/has/default.nix
@@ -2,13 +2,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: rec {
   pname = "has";
-  version = "1.4.0";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "kdabir";
     repo = "has";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-3XsNSl4lQfJjEPNGoFj6ABXGkwOUsg9AFDAz8euZApE=";
+    hash = "sha256-TL8VwFx2tf+GkBwz0ILQg0pwcLJSTky57Wx9OW5+lS4=";
   };
 
   dontBuild = true;
