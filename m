From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azahar: 2120.2 -> 2120.3
Date: Fri, 18 Apr 2025 18:07:22 +0000
Message-ID: <399809.patch.a7c25e2d69cd@nixpkgs.nixlore.dev>
In-Reply-To: <399809@nixpkgs.nixlore.dev>
References: <399809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399809/commits/a7c25e2d69cdf8f98a48b4e9c9879a65e0430e5d
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azahar/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
index 1e1070f1759d..46daa2984f37 100644
--- a/pkgs/by-name/az/azahar/package.nix
+++ b/pkgs/by-name/az/azahar/package.nix
@@ -43,7 +43,6 @@
   cubeb,
   useDiscordRichPresence ? true,
   rapidjson,
-  azahar,
 }:
 let
   inherit (lib)
@@ -54,13 +53,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "azahar";
-  version = "2120.2";
+  version = "2120.3";
 
   src = fetchzip {
     # TODO: use this when https://github.com/azahar-emu/azahar/issues/779 is resolved
     # url = "https://github.com/azahar-emu/azahar/releases/download/${finalAttrs.version}/lime3ds-unified-source-${finalAttrs.version}.tar.xz";
-    url = "https://github.com/azahar-emu/azahar/releases/download/${finalAttrs.version}/azahar-unified-source-20250329-32bb14f.tar.xz";
-    hash = "sha256-OyAc4nePQDuuwb+/ABnNe5ihPqMEoAqNeCYvME7SIio=";
+    url = "https://github.com/azahar-emu/azahar/releases/download/${finalAttrs.version}/azahar-unified-source-20250414-00e3bbb.tar.xz";
+    hash = "sha256-3QKicmpmWDM7x9GDJ8sxm2Xu+0Yfho4LkSWMp+ixzRk=";
   };
 
   nativeBuildInputs = [
