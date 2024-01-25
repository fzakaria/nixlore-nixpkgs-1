From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] yuzuPackages.compat-list: unstable-2024-01-21 -> unstable-2024-01-27
Date: Thu, 25 Jan 2024 19:49:38 +0000
Message-ID: <283822.patch.cfa9cb74724b@nixpkgs.nixlore.dev>
In-Reply-To: <283822@nixpkgs.nixlore.dev>
References: <283822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283822/commits/cfa9cb74724b231c015675f8bf7cc97c3182dd5f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/yuzu/compat-list.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/yuzu/compat-list.nix b/pkgs/applications/emulators/yuzu/compat-list.nix
index d549a17a9064..e95d2099e2d1 100644
--- a/pkgs/applications/emulators/yuzu/compat-list.nix
+++ b/pkgs/applications/emulators/yuzu/compat-list.nix
@@ -1,13 +1,13 @@
 { stdenv, fetchFromGitHub, unstableGitUpdater }:
 stdenv.mkDerivation {
   pname = "yuzu-compatibility-list";
-  version = "unstable-2024-01-21";
+  version = "unstable-2024-01-27";
 
   src = fetchFromGitHub {
     owner = "flathub";
     repo = "org.yuzu_emu.yuzu";
-    rev = "a3dd360e8b6e8c0c93d40f00416534c8b4bcd59a";
-    hash = "sha256-nXh5cJTS1zCa6GoH+AoisTIohsRruycqosxpmFAsaSw=";
+    rev = "c01bdbbfda3e2558930fcced63b6d02b646f881b";
+    hash = "sha256-TDmzBxeJq4gJvU88hJaXN7U3PYOqI1OrkenlH1GJo8g=";
   };
 
   buildCommand = ''
