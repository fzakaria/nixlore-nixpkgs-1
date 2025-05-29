From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxqt.qps: 2.11.0 -> 2.11.1
Date: Thu, 29 May 2025 11:39:45 +0000
Message-ID: <412061.patch.d93b8944ef6b@nixpkgs.nixlore.dev>
In-Reply-To: <412061@nixpkgs.nixlore.dev>
References: <412061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412061/commits/d93b8944ef6b4e6aa930ec6e1ebe363d1c883740
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lxqt/qps/compare/2.11.0...2.11.1
---
 pkgs/desktops/lxqt/qps/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/lxqt/qps/default.nix b/pkgs/desktops/lxqt/qps/default.nix
index 3931917b2607..86d2b4d7767d 100644
--- a/pkgs/desktops/lxqt/qps/default.nix
+++ b/pkgs/desktops/lxqt/qps/default.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation rec {
   pname = "qps";
-  version = "2.11.0";
+  version = "2.11.1";
 
   src = fetchFromGitHub {
     owner = "lxqt";
     repo = pname;
     rev = version;
-    hash = "sha256-Ob9SSN7czCx2I/4fTfwEc1jPEvArpovRFjFnwQqHPUM=";
+    hash = "sha256-uWKTcFO5CoTU5jXB9x5tQ0goEvUpMaeUlMlTG2/xvYg=";
   };
 
   nativeBuildInputs = [
