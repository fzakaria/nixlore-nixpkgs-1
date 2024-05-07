From: "Andrew Morgan" <andrew@amorgan.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] mealie: 1.2.0 -> 1.6.0
Date: Tue, 07 May 2024 00:14:16 +0000
Message-ID: <309671.patch.1bfeb7079b1e@nixpkgs.nixlore.dev>
In-Reply-To: <309671@nixpkgs.nixlore.dev>
References: <309671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309671/commits/1bfeb7079b1e88008e2ca7ebc1f97209470ae751
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mealie-recipes/mealie/releases/tag/v1.6.0
---
 pkgs/by-name/me/mealie/mealie-frontend.nix | 2 +-
 pkgs/by-name/me/mealie/package.nix         | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/mealie/mealie-frontend.nix b/pkgs/by-name/me/mealie/mealie-frontend.nix
index a98d22761e71..477dcd993abc 100644
--- a/pkgs/by-name/me/mealie/mealie-frontend.nix
+++ b/pkgs/by-name/me/mealie/mealie-frontend.nix
@@ -6,7 +6,7 @@ src: version:
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${src}/frontend/yarn.lock";
-    hash = "sha256-zQUD/PQWzp2Q6fiVmLicvSusXffu6s9q3x/aAUnCN38=";
+    hash = "sha256-a2kIOQHaMzaMWId6+SSYN+SPQM2Ipa+F1ztFZgo3R6A=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index bc12adc093df..407b3b7d99ac 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -9,12 +9,12 @@
 }:
 
 let
-  version = "1.2.0";
+  version = "1.6.0";
   src = fetchFromGitHub {
     owner = "mealie-recipes";
     repo = "mealie";
     rev = "v${version}";
-    sha256 = "sha256-Kc49XDWcZLeJaYgiAO2/mHeVSOLMeiPr3U32e0IYfdU=";
+    sha256 = "sha256-T7rLlfkXvg5quRSKyNW9G/bf+LK6DCXgiddS1qteu80=";
   };
 
   frontend = callPackage (import ./mealie-frontend.nix src version) { };
