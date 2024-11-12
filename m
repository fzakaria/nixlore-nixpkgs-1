From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsystemtap: 5.1 -> 5.2
Date: Tue, 12 Nov 2024 06:59:28 +0000
Message-ID: <355363.patch.60e5f58f3b9a@nixpkgs.nixlore.dev>
In-Reply-To: <355363@nixpkgs.nixlore.dev>
References: <355363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355363/commits/60e5f58f3b9af114b3991a1e6efd602577ced178
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsystemtap/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libsystemtap/package.nix b/pkgs/by-name/li/libsystemtap/package.nix
index c227f689074b..31ad14a42cd4 100644
--- a/pkgs/by-name/li/libsystemtap/package.nix
+++ b/pkgs/by-name/li/libsystemtap/package.nix
@@ -4,14 +4,14 @@
 , elfutils
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "libsystemtap";
-  version = "5.1";
+  version = "5.2";
 
   src = fetchgit {
     url = "git://sourceware.org/git/systemtap.git";
-    rev = "release-5.1";
-    hash = "sha256-3rhDllsgYGfh1gb5frUrlkzdz57A6lcvBELtgvb5Q7M=";
+    rev = "release-${version}";
+    hash = "sha256-SUPNarZW8vdK9hQaI2kU+rfKWIPiXB4BvJvRNC1T9tU=";
   };
 
   dontBuild = true;
