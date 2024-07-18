From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] turbo: licenses.mpl20 -> licenses.mit
Date: Thu, 18 Jul 2024 23:56:45 +0000
Message-ID: <328295.patch.711d9f11ce6c@nixpkgs.nixlore.dev>
In-Reply-To: <328295@nixpkgs.nixlore.dev>
References: <328295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328295/commits/711d9f11ce6c352b905151bd3f2a9a3604a9357d
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/330110
---
 pkgs/by-name/tu/turbo-unwrapped/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tu/turbo-unwrapped/package.nix b/pkgs/by-name/tu/turbo-unwrapped/package.nix
index 42908110f865..d3f0959577d1 100644
--- a/pkgs/by-name/tu/turbo-unwrapped/package.nix
+++ b/pkgs/by-name/tu/turbo-unwrapped/package.nix
@@ -86,7 +86,7 @@ rustPlatform.buildRustPackage rec {
     description = "High-performance build system for JavaScript and TypeScript codebases";
     homepage = "https://turbo.build/";
     changelog = "https://github.com/vercel/turbo/releases/tag/v${version}";
-    license = lib.licenses.mpl20;
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       dlip
       getchoo
