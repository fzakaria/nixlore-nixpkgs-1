From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quarkus: 3.40.1.1 -> 4.0.2
Date: Sat, 12 Dec 2026 14:23:24 +0000
Message-ID: <601370.patch.a4cca8ab3f87@nixpkgs.nixlore.dev>
In-Reply-To: <601370@nixpkgs.nixlore.dev>
References: <601370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601370/commits/a4cca8ab3f87da20f955290dd4b2c058047a8e05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quarkus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quarkus/package.nix b/pkgs/by-name/qu/quarkus/package.nix
index 0ba808ef8856..60b4a44219ea 100644
--- a/pkgs/by-name/qu/quarkus/package.nix
+++ b/pkgs/by-name/qu/quarkus/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "quarkus-cli";
-  version = "3.40.1.1";
+  version = "4.0.2";
 
   src = fetchurl {
     url = "https://github.com/quarkusio/quarkus/releases/download/${finalAttrs.version}/quarkus-cli-${finalAttrs.version}.tar.gz";
-    hash = "sha256-g1XFXOEWzaBi5v9WqAEP7u98BMcPCr16zdLoaEjccYQ=";
+    hash = "sha256-PTrxmIkfP/kYWWrk0YjWbc0JNKsrZETICuz6dgjo04A=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
