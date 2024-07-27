From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] remind: 05.00.01 -> 05.00.02
Date: Sat, 27 Jul 2024 00:07:04 +0000
Message-ID: <330300.patch.66408991dd3b@nixpkgs.nixlore.dev>
In-Reply-To: <330300@nixpkgs.nixlore.dev>
References: <330300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330300/commits/66408991dd3bd99aebcab382af6411eaa9df298c
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/remind/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/remind/default.nix b/pkgs/tools/misc/remind/default.nix
index 51448931dcfb..27f245538989 100644
--- a/pkgs/tools/misc/remind/default.nix
+++ b/pkgs/tools/misc/remind/default.nix
@@ -9,11 +9,11 @@
 
 tcl.mkTclDerivation rec {
   pname = "remind";
-  version = "05.00.01";
+  version = "05.00.02";
 
   src = fetchurl {
     url = "https://dianne.skoll.ca/projects/remind/download/remind-${version}.tar.gz";
-    hash = "sha256-tj36/lLn67/hkNMrRVGXRLqQ9Sx6oDKZHeajiSYn97c=";
+    hash = "sha256-XxVjAV3TGDPI8XaFXXSminsMffq8m8ljw68YMIC2lYg=";
   };
 
   propagatedBuildInputs = lib.optionals tkremind [ tcllib tk ];
