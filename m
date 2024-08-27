From: "Vincent Ambo" <mail@tazj.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] eaglemode: 0.96.1 -> 0.96.2
Date: Tue, 27 Aug 2024 13:41:20 +0000
Message-ID: <337714.patch.da1481e4bcfd@nixpkgs.nixlore.dev>
In-Reply-To: <337714@nixpkgs.nixlore.dev>
References: <337714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337714/commits/da1481e4bcfda1d6e6066eddaf80c32460a4ea99
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version of Eagle Mode contains various bug fixes, see the upstream change
log:

https://sourceforge.net/p/eaglemode/news/2024/05/eagle-mode-0962-released/

Tested locally, all good.
---
 pkgs/applications/misc/eaglemode/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/eaglemode/default.nix b/pkgs/applications/misc/eaglemode/default.nix
index b40d6b579d92..aa2b7fc8c47d 100644
--- a/pkgs/applications/misc/eaglemode/default.nix
+++ b/pkgs/applications/misc/eaglemode/default.nix
@@ -28,11 +28,11 @@
 
 stdenv.mkDerivation rec {
   pname = "eaglemode";
-  version = "0.96.1";
+  version = "0.96.2";
 
   src = fetchurl {
     url = "mirror://sourceforge/eaglemode/${pname}-${version}.tar.bz2";
-    hash = "sha256-FIhCcMghzLg7Odcsou9hBw7kIaqLVUFEAKUk9uwRNNw=";
+    hash = "sha256:1al5n2mcjp0hmsvi4hsdmzd7i0id5i3255xplk0il1nmzydh312a";
   };
 
   # Fixes "Error: No time zones found." on the clock
