From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nix-forecast: fix meta.changelog
Date: Sat, 04 Jan 2025 05:23:41 +0000
Message-ID: <370794.patch.5d3993b95de5@nixpkgs.nixlore.dev>
In-Reply-To: <370794@nixpkgs.nixlore.dev>
References: <370794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370794/commits/5d3993b95de59a146cd406bf8d58a60d6eac3c07
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-forecast/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-forecast/package.nix b/pkgs/by-name/ni/nix-forecast/package.nix
index 8171e0f6a2eb..dd509a5de072 100644
--- a/pkgs/by-name/ni/nix-forecast/package.nix
+++ b/pkgs/by-name/ni/nix-forecast/package.nix
@@ -52,7 +52,7 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Check the forecast for today's Nix builds";
     homepage = "https://github.com/getchoo/nix-forecast";
-    changelog = "https://github.com/getchoo/nix-forecast/releases/tag/${version}";
+    changelog = "https://github.com/getchoo/nix-forecast/releases/tag/v${version}";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ getchoo ];
     mainProgram = "nix-forecast";
