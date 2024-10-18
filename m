From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] system76-scheduler: 2.0.1 -> 2.0.2
Date: Fri, 18 Oct 2024 05:28:36 +0000
Message-ID: <349456.patch.3b7432ff22aa@nixpkgs.nixlore.dev>
In-Reply-To: <349456@nixpkgs.nixlore.dev>
References: <349456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349456/commits/3b7432ff22aa31eeffdd5df29d47feb78a336c21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/system76-scheduler/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/system76-scheduler/package.nix b/pkgs/by-name/sy/system76-scheduler/package.nix
index 9378c59ee063..790ae79bc72f 100644
--- a/pkgs/by-name/sy/system76-scheduler/package.nix
+++ b/pkgs/by-name/sy/system76-scheduler/package.nix
@@ -7,7 +7,7 @@
 , dbus }:
 
 let
-  version = "2.0.1";
+  version = "2.0.2";
 in rustPlatform.buildRustPackage {
   pname = "system76-scheduler";
   inherit version;
@@ -15,9 +15,9 @@ in rustPlatform.buildRustPackage {
     owner = "pop-os";
     repo = "system76-scheduler";
     rev = version;
-    hash = "sha256-o4noaLBXHDe7pMBHfQ85uzKJzwbBE5mkWq8h9l6iIZs=";
+    hash = "sha256-5GiHmu++YRCewDHm/qxKmQwDIAZwlW5Eya/fDriVSdA=";
   };
-  cargoHash = "sha256-hpFDAhOzm4v3lBWwAl/10pS5xvKCScdKsp5wpCeQ+FE=";
+  cargoHash = "sha256-HxNqGe+KrmOoLgaKY9pniPWFF/hehSi1dgZn4LPE7OA=";
 
   nativeBuildInputs = [ pkg-config rustPlatform.bindgenHook ];
   buildInputs = [ dbus pipewire ];
