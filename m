From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meowpdf: 1.0.0 -> 1.1.0
Date: Wed, 28 May 2025 20:13:34 +0000
Message-ID: <411872.patch.2621a2d838de@nixpkgs.nixlore.dev>
In-Reply-To: <411872@nixpkgs.nixlore.dev>
References: <411872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411872/commits/2621a2d838de4b8678e46a0a73b73be15b890e09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meowpdf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/meowpdf/package.nix b/pkgs/by-name/me/meowpdf/package.nix
index 12178de39838..c2b892f8054f 100644
--- a/pkgs/by-name/me/meowpdf/package.nix
+++ b/pkgs/by-name/me/meowpdf/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "meowpdf";
-  version = "1.0.0";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "monoamine11231";
     repo = "meowpdf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-C5GqyZW0pDmBuaKM890hx2JZtkZqZx+x/RZFCPhpjho=";
+    hash = "sha256-2mV/B0bu6HX2mBF7ogcTeZrfepDCzBemad3SwT1aHDs=";
   };
 
-  cargoHash = "sha256-hCGMm0ORKuyyWU5D9k+nthSwmq8ALz0qASLDaMiW30U=";
+  cargoHash = "sha256-dSM2F5HAgCOMJHSGeGpGqwnqcSkaTBD+8LV+/gJuDYQ=";
 
   nativeBuildInputs = [
     pkg-config
