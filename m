From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reflection-cpp: 0.3.0 -> 0.4.0
Date: Mon, 12 May 2025 20:01:44 +0000
Message-ID: <406557.patch.8eec18accbe0@nixpkgs.nixlore.dev>
In-Reply-To: <406557@nixpkgs.nixlore.dev>
References: <406557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406557/commits/8eec18accbe0c2a2d2b7cc3f79be3b1f21256506
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reflection-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/reflection-cpp/package.nix b/pkgs/by-name/re/reflection-cpp/package.nix
index 0328d8b6716e..5030321129fb 100644
--- a/pkgs/by-name/re/reflection-cpp/package.nix
+++ b/pkgs/by-name/re/reflection-cpp/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "reflection-cpp";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "contour-terminal";
     repo = "reflection-cpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3TVoJkM+4RmB+KwWEpGo7gvzqCASNBmDHT+AzkR5KKk=";
+    hash = "sha256-ylaAS0zlkiJlBwibFBIyNOQ2h6IGRXTiKV1g6So9M9s=";
   };
 
   nativeBuildInputs = [ cmake ];
