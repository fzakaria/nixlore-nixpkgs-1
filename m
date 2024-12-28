From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] xfce.ristretto: 0.13.2 -> 0.13.3
Date: Sat, 28 Dec 2024 09:53:12 +0000
Message-ID: <368767.patch.166b204de055@nixpkgs.nixlore.dev>
In-Reply-To: <368767@nixpkgs.nixlore.dev>
References: <368767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368767/commits/166b204de05501727137b8894962d1df19ad3876
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/ristretto/-/compare/ristretto-0.13.2...ristretto-0.13.3
---
 pkgs/desktops/xfce/applications/ristretto/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/ristretto/default.nix b/pkgs/desktops/xfce/applications/ristretto/default.nix
index 389fe02773be..bc13fa546489 100644
--- a/pkgs/desktops/xfce/applications/ristretto/default.nix
+++ b/pkgs/desktops/xfce/applications/ristretto/default.nix
@@ -16,10 +16,10 @@
 mkXfceDerivation {
   category = "apps";
   pname = "ristretto";
-  version = "0.13.2";
+  version = "0.13.3";
   odd-unstable = false;
 
-  sha256 = "sha256-FKgNKQ2l4FGvEvmppf+RTxMXU6TfsZVFBVii4zr4ASc=";
+  sha256 = "sha256-cJMHRN4Wl6Fm0yoVqe0h30ZUlE1+Hw1uEDBHfHXBbC0=";
 
   buildInputs = [
     glib
@@ -30,8 +30,6 @@ mkXfceDerivation {
     xfconf
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
-
   postInstall = ''
     # Pull in JXL and WebP support for ristretto.
     # In postInstall to run before gappsWrapperArgsHook.
