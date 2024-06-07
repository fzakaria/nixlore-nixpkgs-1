From: "Reed" <mrnitsuj1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mods: 1.3.1 -> 1.4.0
Date: Fri, 07 Jun 2024 05:47:54 +0000
Message-ID: <317924.patch.c7665a7066a7@nixpkgs.nixlore.dev>
In-Reply-To: <317924@nixpkgs.nixlore.dev>
References: <317924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317924/commits/c7665a7066a79c0a6f78597b2137b62aa2f1a7ef
X-GitHub-Login: reedrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mods/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mods/package.nix b/pkgs/by-name/mo/mods/package.nix
index a653fb3de0c4..8f3b3b78220c 100644
--- a/pkgs/by-name/mo/mods/package.nix
+++ b/pkgs/by-name/mo/mods/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule rec {
   pname = "mods";
-  version = "1.3.1";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "charmbracelet";
     repo = "mods";
     rev = "v${version}";
-    hash = "sha256-9sr6R7Keg9NQQapZKnjfrMOJilQEYCs8AS04TuNWQ68=";
+    hash = "sha256-MlFWYoSyk1i2uaD04chajsxKlRMtRceJOCrADMrEL60=";
   };
 
-  vendorHash = "sha256-BL5bxyeVkcm7GO1Kzk9d/hj2wY50UhauEFq9YQ/JbCE=";
+  vendorHash = "sha256-bfo91VGwLvCGS+BSfe+9/voTFfG4lMOOfK72gSLyv9c=";
 
   ldflags = [
     "-s"
