From: =?utf-8?q?Deividas_Pauk=C5=A1t=C4=97?= <81613945+KaiserCalm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] odin: 0-unstable-2024-10-12 -> dev-2025-01
Date: Fri, 31 Jan 2025 14:13:11 +0000
Message-ID: <378276.patch.8d17f7c93f0d@nixpkgs.nixlore.dev>
In-Reply-To: <378276@nixpkgs.nixlore.dev>
References: <378276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378276/commits/8d17f7c93f0dd116437814072d630edaa585d039
X-GitHub-Login: deivpaukst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
index d6669f2e0a32..8b8ce9205098 100644
--- a/pkgs/by-name/od/odin/package.nix
+++ b/pkgs/by-name/od/odin/package.nix
@@ -15,13 +15,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "odin";
-  version = "0-unstable-2024-10-12";
+  version = "dev-2025-01";
 
   src = fetchFromGitHub {
     owner = "odin-lang";
     repo = "Odin";
-    rev = "af9ae4897ad9e526d74489ddd12cfae179639ff3";
-    hash = "sha256-ky3jiVk2KfOW4JjXqiCTdnbEu7bnmTVupw2r5fwyB00=";
+    rev = "dev-2025-01";
+    hash = "sha256-GXea4+OIFyAhTqmDh2q+ewTUqI92ikOsa2s83UH2r58=";
   };
 
   postPatch =
