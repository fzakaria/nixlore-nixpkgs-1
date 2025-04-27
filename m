From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] starship: add downloadPage and changelog
Date: Sun, 27 Apr 2025 19:26:09 +0000
Message-ID: <402347.patch.e554ddfc3805@nixpkgs.nixlore.dev>
In-Reply-To: <402347@nixpkgs.nixlore.dev>
References: <402347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402347/commits/e554ddfc3805980db6554595eb9b503df2c97568
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2e5c1ceaf21b0208331ecebb950096409178d6e9)
---
 pkgs/tools/misc/starship/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/starship/default.nix b/pkgs/tools/misc/starship/default.nix
index f9ec9bbc17ff..152b51df10c1 100644
--- a/pkgs/tools/misc/starship/default.nix
+++ b/pkgs/tools/misc/starship/default.nix
@@ -73,6 +73,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Minimal, blazing fast, and extremely customizable prompt for any shell";
     homepage = "https://starship.rs";
+    downloadPage = "https://github.com/starship/starship";
+    changelog = "https://github.com/starship/starship/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [
       danth
