From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] principia: 2024.06.28 -> 2024.07.12
Date: Sat, 13 Jul 2024 08:18:30 +0000
Message-ID: <326759.patch.48086b10b36f@nixpkgs.nixlore.dev>
In-Reply-To: <326759@nixpkgs.nixlore.dev>
References: <326759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326759/commits/48086b10b36f1faafacf6ad8f8213c16944d853b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/principia/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/principia/default.nix b/pkgs/games/principia/default.nix
index ba163c0f99e8..ee6fcc9d3373 100644
--- a/pkgs/games/principia/default.nix
+++ b/pkgs/games/principia/default.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "principia";
-  version = "2024.06.28";
+  version = "2024.07.12";
 
   src = fetchFromGitHub {
     owner = "Bithack";
     repo = "principia";
     rev = finalAttrs.version;
-    hash = "sha256-S7p/Jcpp42vsdKGFgxLb2IeePB0ktKuMQLJzvXyZilg=";
+    hash = "sha256-JZXarRXScn7/0uve3Ul9dxMz0TE3N8E1VR1nasl051Q=";
   };
 
   nativeBuildInputs = [
