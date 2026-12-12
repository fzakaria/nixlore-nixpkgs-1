From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] cinnamon: 6.8.4 -> 6.8.6
Date: Sat, 12 Dec 2026 15:41:57 +0000
Message-ID: <601406.patch.e5f2a7f8ef67@nixpkgs.nixlore.dev>
In-Reply-To: <601406@nixpkgs.nixlore.dev>
References: <601406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601406/commits/e5f2a7f8ef67f47fbb634d0f297dce45e0e9c9b3
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/cinnamon/compare/6.8.4...6.8.6
---
 pkgs/by-name/ci/cinnamon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cinnamon/package.nix b/pkgs/by-name/ci/cinnamon/package.nix
index d1aa417795b5..b607387bf640 100644
--- a/pkgs/by-name/ci/cinnamon/package.nix
+++ b/pkgs/by-name/ci/cinnamon/package.nix
@@ -91,13 +91,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cinnamon";
-  version = "6.8.4";
+  version = "6.8.6";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "cinnamon";
     tag = finalAttrs.version;
-    hash = "sha256-Rvqgx/kIqiKc5IQzHmU+c5YbOUI+7fYNDmU2sRGu0dw=";
+    hash = "sha256-mihJU8gl5zri6ZmMrhaWI73RgpdxSkxuzjNVLKRQgsE=";
   };
 
   patches = [
