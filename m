From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] agorakit: switch to buildComposerProject2
Date: Fri, 07 Feb 2025 13:36:00 +0000
Message-ID: <380093.patch.e34a63e2b4ff@nixpkgs.nixlore.dev>
In-Reply-To: <380093@nixpkgs.nixlore.dev>
References: <380093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380093/commits/e34a63e2b4ff0efc0e2d48974cd379ec1ecbb1ab
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agorakit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ag/agorakit/package.nix b/pkgs/by-name/ag/agorakit/package.nix
index f4d478876443..b8cfe9617e3d 100644
--- a/pkgs/by-name/ag/agorakit/package.nix
+++ b/pkgs/by-name/ag/agorakit/package.nix
@@ -5,7 +5,7 @@
   dataDir ? "/var/lib/agorakit",
 }:
 
-php.buildComposerProject (finalAttrs: {
+php.buildComposerProject2 (finalAttrs: {
   pname = "agorakit";
   version = "1.9.2";
 
@@ -26,7 +26,7 @@ php.buildComposerProject (finalAttrs: {
     runHook postInstall
   '';
 
-  vendorHash = "sha256-5ypBA9Qb8jHzAtvNBHkJfsLIf3Pfw1LvYmHP/hED2ig=";
+  vendorHash = "sha256-EepkEMqzRJUqw4PrPclY9BM4AGlQZJpYLWjIyaX15PA=";
   composerStrictValidation = false;
 
   meta = {
