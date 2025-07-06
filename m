From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig-shell-completions: 0-unstable-2024-07-08 -> 0-unstable-2025-06-29
Date: Sun, 06 Jul 2025 17:30:18 +0000
Message-ID: <422980.patch.c7d484f5eedd@nixpkgs.nixlore.dev>
In-Reply-To: <422980@nixpkgs.nixlore.dev>
References: <422980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422980/commits/c7d484f5eeddd3560adb76e19835a9f18269cc2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zig-shell-completions/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zi/zig-shell-completions/package.nix b/pkgs/by-name/zi/zig-shell-completions/package.nix
index 54839e16eddc..6cdf02712a31 100644
--- a/pkgs/by-name/zi/zig-shell-completions/package.nix
+++ b/pkgs/by-name/zi/zig-shell-completions/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zig-shell-completions";
-  version = "0-unstable-2024-07-08";
+  version = "0-unstable-2025-06-29";
 
   src = fetchFromGitHub {
     owner = "ziglang";
     repo = "shell-completions";
-    rev = "8d3db71e9a0497de98946b2ca2ee7e87d106607e";
-    hash = "sha256-iil6M59S94f9SojTnwdWGOlIO/QOV77fJOUjyBa7jMk=";
+    rev = "4f91bcbe28cec28ff707d5e032333cbdbfa01161";
+    hash = "sha256-4uzM5pFnYf5dTkw3igzWUCYYsBZVTrb/mFf5iHFiGT4=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
