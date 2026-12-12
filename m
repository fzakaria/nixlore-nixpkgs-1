From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tixati: 3.44 -> 3.45
Date: Sat, 12 Dec 2026 12:50:52 +0000
Message-ID: <601327.patch.5cd5e93deb55@nixpkgs.nixlore.dev>
In-Reply-To: <601327@nixpkgs.nixlore.dev>
References: <601327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601327/commits/5cd5e93deb55002ddd02ce389730cabdbe692245
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tixati/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tixati/package.nix b/pkgs/by-name/ti/tixati/package.nix
index 092996623cf8..2a40822df5f2 100644
--- a/pkgs/by-name/ti/tixati/package.nix
+++ b/pkgs/by-name/ti/tixati/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tixati";
-  version = "3.44";
+  version = "3.45";
 
   src = fetchurl {
     url = "https://download.tixati.com/tixati-${finalAttrs.version}-1.x86_64.manualinstall.tar.gz";
-    hash = "sha256-OwYAGaSOt6m3vQFGCszrxAeeGjEF6nfsZszXvJX4kR8=";
+    hash = "sha256-+qM3J6E9UW679Vfvl3jzrrCdtH1Dh+brA5gNGvmILQM=";
   };
 
   nativeBuildInputs = [ autoPatchelfHook ];
