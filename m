From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mimir: 2.14.2 -> 2.14.3
Date: Mon, 06 Jan 2025 13:51:21 +0000
Message-ID: <371447.patch.0b8505cd7a0a@nixpkgs.nixlore.dev>
In-Reply-To: <371447@nixpkgs.nixlore.dev>
References: <371447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371447/commits/0b8505cd7a0a59397efa197f4066e7e9968db2d9
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/grafana/mimir/blob/mimir-2.14.3/CHANGELOG.md#2143
---
 pkgs/by-name/mi/mimir/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mimir/package.nix b/pkgs/by-name/mi/mimir/package.nix
index 5e1e4deb449c..c2449e594ff4 100644
--- a/pkgs/by-name/mi/mimir/package.nix
+++ b/pkgs/by-name/mi/mimir/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule rec {
   pname = "mimir";
-  version = "2.14.2";
+  version = "2.14.3";
 
   src = fetchFromGitHub {
     rev = "${pname}-${version}";
     owner = "grafana";
     repo = pname;
-    hash = "sha256-y+87cMG9Ilyb99EeLp/UjIEl+5e1zyfoaFLW5i12gGY=";
+    hash = "sha256-nfGBf0LfnaHAysqH53PLPn7RO9uyklBylN9ty4LV8r0=";
   };
 
   vendorHash = null;
@@ -38,7 +38,7 @@ buildGoModule rec {
     updateScript = nix-update-script {
       extraArgs = [
         "--version-regex"
-        "mimir-([0-9.]+)"
+        "mimir-(2\\.14\\.[0-9.]+)"
       ];
     };
     tests = {
