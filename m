From: "ilys" <185637611+ilyist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonlight: 1.3.16 -> 1.3.18
Date: Thu, 15 May 2025 14:05:06 +0000
Message-ID: <407365.patch.e0d7806f60b5@nixpkgs.nixlore.dev>
In-Reply-To: <407365@nixpkgs.nixlore.dev>
References: <407365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407365/commits/e0d7806f60b5d4a7e45015660f7c48efc102e092
X-GitHub-Login: ilyist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moonlight/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/moonlight/package.nix b/pkgs/by-name/mo/moonlight/package.nix
index 0e0c64946b9c..c84e93195003 100644
--- a/pkgs/by-name/mo/moonlight/package.nix
+++ b/pkgs/by-name/mo/moonlight/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "moonlight";
-  version = "1.3.16";
+  version = "1.3.18";
 
   src = fetchFromGitHub {
     owner = "moonlight-mod";
     repo = "moonlight";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aLx/HDrnGTgcRZFs5kiiz173yi/RnARERDKIq+p4OJw=";
+    hash = "sha256-CPBdZ/1mQAw0cC36D1Yo+ml+3eDDJtfSELYNIF0fKRw=";
   };
 
   nativeBuildInputs = [
