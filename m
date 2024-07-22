From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wf-touch: 0-unstable-2021-03-19 -> 0-unstable-2026-07-18
Date: Mon, 22 Jul 2024 03:30:16 +0000
Message-ID: <329059.patch.9151db7ef62c@nixpkgs.nixlore.dev>
In-Reply-To: <329059@nixpkgs.nixlore.dev>
References: <329059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329059/commits/9151db7ef62c295118b18f7275b6f5d2051ad9a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wf/wf-touch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wf/wf-touch/package.nix b/pkgs/by-name/wf/wf-touch/package.nix
index 2c32f563db2d..4a11cf27f9d9 100644
--- a/pkgs/by-name/wf/wf-touch/package.nix
+++ b/pkgs/by-name/wf/wf-touch/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation {
   pname = "wf-touch";
-  version = "0-unstable-2021-03-19";
+  version = "0-unstable-2026-07-18";
 
   src = fetchFromGitHub {
     owner = "WayfireWM";
     repo = "wf-touch";
-    rev = "8974eb0f6a65464b63dd03b842795cb441fb6403";
-    hash = "sha256-MjsYeKWL16vMKETtKM5xWXszlYUOEk3ghwYI85Lv4SE=";
+    rev = "d7ae5e7fa4de9536e2de2af74f168f981eb8a77a";
+    hash = "sha256-RTm9oz0GqvvrbL6jSyN3WekdWWhk39K2bdOScajZdS0=";
   };
 
   nativeBuildInputs = [
