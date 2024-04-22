From: "matus.benko" <matus.benko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mockoon: 8.0.0 -> 8.1.1
Date: Mon, 22 Apr 2024 19:39:20 +0000
Message-ID: <306091.patch.0fbbf07434f9@nixpkgs.nixlore.dev>
In-Reply-To: <306091@nixpkgs.nixlore.dev>
References: <306091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306091/commits/0fbbf07434f9b35185fd26b86f819970c5b2a6db
X-GitHub-Login: PrimaMateria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/mockoon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/mockoon/default.nix b/pkgs/tools/networking/mockoon/default.nix
index dcf6291abc6b..60109b353068 100644
--- a/pkgs/tools/networking/mockoon/default.nix
+++ b/pkgs/tools/networking/mockoon/default.nix
@@ -6,11 +6,11 @@
 
 let
   pname = "mockoon";
-  version = "8.0.0";
+  version = "8.1.1";
 
   src = fetchurl {
     url = "https://github.com/mockoon/mockoon/releases/download/v${version}/mockoon-${version}.x86_64.AppImage";
-    hash = "sha256-mhUjV8yFXS76kJDj28VeIv4/PlnKos/Ugo9k3RHnRaM=";
+    hash = "sha256-USL/arTewBOe6xiN5iIB5eayU62xHY47y5OS8YWtIUs=";
   };
 
   appimageContents = appimageTools.extractType2 {
