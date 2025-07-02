From: "Syl" <syl@sperg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tldx: 1.2.4 -> 1.2.5
Date: Wed, 02 Jul 2025 17:21:51 +0000
Message-ID: <421857.patch.2bcec3dcb211@nixpkgs.nixlore.dev>
In-Reply-To: <421857@nixpkgs.nixlore.dev>
References: <421857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421857/commits/2bcec3dcb21189be61ffbf8397ffc5fdf27dc6fe
X-GitHub-Login: Sylonin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tldx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tl/tldx/package.nix b/pkgs/by-name/tl/tldx/package.nix
index 4e52c3492d4e..02541e443d0d 100644
--- a/pkgs/by-name/tl/tldx/package.nix
+++ b/pkgs/by-name/tl/tldx/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tldx";
-  version = "1.2.4";
+  version = "1.2.5";
 
   src = fetchFromGitHub {
     owner = "brandonyoungdev";
     repo = "tldx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-inX/27nzju1ns6fKF3iFmgYOd8KpI/cLX+UM8LjeOVw=";
+    hash = "sha256-ko1WI6PdISa6KVDwBtEMl2ozulWNbyWesQa9TBnk0Yw=";
   };
 
-  vendorHash = "sha256-gNU1YcvRXOvPsniZKE+XEQ7YaJTc5qjTRgCrnNMjfXw=";
+  vendorHash = "sha256-MAfHqnV/6N8MwBHyjBMh6zGtMrqSk5NTsSVXScrINu4=";
 
   ldflags = [
     "-s"
