From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] skim: update meta.homepage
Date: Tue, 17 Dec 2024 14:28:32 +0000
Message-ID: <365917.patch.3847586e8e2b@nixpkgs.nixlore.dev>
In-Reply-To: <365917@nixpkgs.nixlore.dev>
References: <365917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365917/commits/3847586e8e2ba8b0077cdc50fd8a3cc2824f9ca5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 55ad89082d5892ec8693184cbf2292fd52cc4525)
---
 pkgs/by-name/sk/skim/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sk/skim/package.nix b/pkgs/by-name/sk/skim/package.nix
index 58b0f145a68d..e819ec8f53b7 100644
--- a/pkgs/by-name/sk/skim/package.nix
+++ b/pkgs/by-name/sk/skim/package.nix
@@ -64,7 +64,7 @@ rustPlatform.buildRustPackage rec {
 
   meta = {
     description = "Command-line fuzzy finder written in Rust";
-    homepage = "https://github.com/lotabout/skim";
+    homepage = "https://github.com/skim-rs/skim";
     changelog = "https://github.com/skim-rs/skim/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
