From: "Johannes Maier" <johannes.maier@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcli: 2.2.0 -> 2.6.0
Date: Sat, 18 Jan 2025 09:29:33 +0000
Message-ID: <374763.patch.c8221984a731@nixpkgs.nixlore.dev>
In-Reply-To: <374763@nixpkgs.nixlore.dev>
References: <374763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374763/commits/c8221984a731199bc50d75f1eab6eca46859f784
X-GitHub-Login: kenranunderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcli/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gc/gcli/package.nix b/pkgs/by-name/gc/gcli/package.nix
index d6a69fa6da01..fc9b54a84b27 100644
--- a/pkgs/by-name/gc/gcli/package.nix
+++ b/pkgs/by-name/gc/gcli/package.nix
@@ -3,7 +3,6 @@
   fetchFromGitHub,
   stdenv,
   curl,
-  autoreconfHook,
   pkg-config,
   byacc,
   flex,
@@ -11,17 +10,16 @@
 
 stdenv.mkDerivation rec {
   pname = "gcli";
-  version = "2.2.0";
+  version = "2.6.0";
 
   src = fetchFromGitHub {
     owner = "herrhotzenplotz";
     repo = "gcli";
-    rev = version;
-    hash = "sha256-extVTaTWVFXSTiXlZ/MtiiFdc/KZEDkc+A7xxylJaM4=";
+    rev = "v${version}";
+    hash = "sha256-60B1XRoeSjSEo5nxrCJL9lizq7ELGe8+hdmC4lkMhis=";
   };
 
   nativeBuildInputs = [
-    autoreconfHook
     pkg-config
     byacc
     flex
