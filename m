From: "municorn" <municorn@musicaloft.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wivrn: 0.23.2 -> 0.24
Date: Sun, 06 Apr 2025 17:21:01 +0000
Message-ID: <396602.patch.9a4d51c47631@nixpkgs.nixlore.dev>
In-Reply-To: <396602@nixpkgs.nixlore.dev>
References: <396602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396602/commits/9a4d51c47631e40dce55253c0460594005b443c0
X-GitHub-Login: muni-corn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wivrn/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
index a55ee1dc5cf4..4f3f71d4d3ea 100644
--- a/pkgs/by-name/wi/wivrn/package.nix
+++ b/pkgs/by-name/wi/wivrn/package.nix
@@ -77,13 +77,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "wivrn";
-  version = "0.23.2";
+  version = "0.24";
 
   src = fetchFromGitHub {
     owner = "wivrn";
     repo = "wivrn";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-KpsS0XssSnE2Fj5rrXq1h+yNHhF7BzfPxwRUhZUZEaw=";
+    hash = "sha256-0F+JHhVT/Axo+ycoh/qCL/jVncD+GrcuvYrxKE+UFGc=";
   };
 
   monado = applyPatches {
