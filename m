From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] skim: update meta.homepage
Date: Mon, 16 Dec 2024 10:24:43 +0000
Message-ID: <365563.patch.55ad89082d58@nixpkgs.nixlore.dev>
In-Reply-To: <365563@nixpkgs.nixlore.dev>
References: <365563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365563/commits/55ad89082d5892ec8693184cbf2292fd52cc4525
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
