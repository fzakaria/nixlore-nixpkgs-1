From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.lspce: unstable-2024-02-03 -> unstable-2024-04-18
Date: Mon, 22 Apr 2024 01:25:03 +0000
Message-ID: <305872.patch.d7443bb9da05@nixpkgs.nixlore.dev>
In-Reply-To: <305872@nixpkgs.nixlore.dev>
References: <305872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305872/commits/d7443bb9da05ee0481b9868913e9a41c45b7d9ac
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zbelial/lspce/compare/543dcf0ea9e3ff5c142c4365d90b6ae8dc27bd15...4aa973b5d0d854d6ed8dba76e791ae4cf9416793
---
 .../elisp-packages/manual-packages/lspce/default.nix      | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/default.nix
index 34c077da7739..a152ae880129 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/default.nix
@@ -9,13 +9,13 @@
 }:
 
 let
-  version = "unstable-2024-02-03";
+  version = "unstable-2024-04-18";
 
   src = fetchFromGitHub {
     owner = "zbelial";
     repo = "lspce";
-    rev = "543dcf0ea9e3ff5c142c4365d90b6ae8dc27bd15";
-    hash = "sha256-LZWRQOKkTjNo8jecBRholW9SHpiK0SWcV8yObojpvxo=";
+    rev = "4aa973b5d0d854d6ed8dba76e791ae4cf9416793";
+    hash = "sha256-bhjW7t8wddz6VRGaa6fLAaA/mcn57BVBmEjbfcW4O7k=";
   };
 
   meta = {
@@ -30,7 +30,7 @@ let
     inherit version src meta;
     pname = "lspce-module";
 
-    cargoHash = "sha256-W9rsi7o4KvyRoG/pqRKOBbJtUoSW549Sh8+OV9sLcxs=";
+    cargoHash = "sha256-HLYKebVzX9115crvMogbcUlt+r/DYz6CTKoZm0AQjmc=";
 
     checkFlags = [
       # flaky test
