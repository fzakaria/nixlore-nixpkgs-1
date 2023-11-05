From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kbt: 1.2.3 -> 2.0.5
Date: Sun, 05 Nov 2023 13:02:46 +0000
Message-ID: <265648.patch.a16bdd6752d8@nixpkgs.nixlore.dev>
In-Reply-To: <265648@nixpkgs.nixlore.dev>
References: <265648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265648/commits/a16bdd6752d8ec069b954a14abe209036047f8ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kbt/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/kbt/default.nix b/pkgs/applications/misc/kbt/default.nix
index 7e28366b94cc..e2d344c7a7af 100644
--- a/pkgs/applications/misc/kbt/default.nix
+++ b/pkgs/applications/misc/kbt/default.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "kbt";
-  version = "1.2.3";
+  version = "2.0.5";
 
   src = fetchFromGitHub {
     owner = "bloznelis";
     repo = "kbt";
     rev = version;
-    hash = "sha256-AhMl8UuSVKLiIj+EnnmJX8iURjytLByDRLqDkgHGBr0=";
+    hash = "sha256-zpWaRQvEaHBMe0bQeB8PTqIlHs8BZaYJK1NcMA/NtVI=";
   };
 
-  cargoHash = "sha256-pgdI+BoYrdSdQpVN0pH4QMcNAKbjbnrUbAmMpmtfd2s=";
+  cargoHash = "sha256-YqwPVQ2emg4Hm9BAggirIkNB0vdUnNfYGaVwQodfrEM=";
 
   nativeBuildInputs = lib.optionals stdenv.isLinux [
     pkg-config
