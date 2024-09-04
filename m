From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] cpu-x: fix gtk support
Date: Wed, 04 Sep 2024 03:12:51 +0000
Message-ID: <339400.patch.30aa3b074c31@nixpkgs.nixlore.dev>
In-Reply-To: <339400@nixpkgs.nixlore.dev>
References: <339400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339400/commits/30aa3b074c319bd6bd9062cc97fb9238d68596a4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 392c09c842886831f1456ebac4623e27c03988cc)
---
 pkgs/by-name/cp/cpu-x/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cp/cpu-x/package.nix b/pkgs/by-name/cp/cpu-x/package.nix
index ee148ac4decf..0e49d8b20181 100644
--- a/pkgs/by-name/cp/cpu-x/package.nix
+++ b/pkgs/by-name/cp/cpu-x/package.nix
@@ -28,6 +28,7 @@
   dbus,
   at-spi2-core,
   libXtst,
+  gtkmm3,
 }:
 
 # Known issues:
@@ -55,6 +56,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     gtk3
+    gtkmm3
     ncurses
     libcpuid
     pciutils
