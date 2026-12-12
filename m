From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruff: 0.17.4 -> 0.17.7
Date: Sat, 12 Dec 2026 13:21:52 +0000
Message-ID: <601344.patch.5c8c516a1502@nixpkgs.nixlore.dev>
In-Reply-To: <601344@nixpkgs.nixlore.dev>
References: <601344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601344/commits/5c8c516a1502770fd79eb4efccc65817787f06d6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/astral-sh/ruff/compare/0.17.4...0.17.7

Changelog: https://github.com/astral-sh/ruff/releases/tag/0.17.7
---
 pkgs/by-name/ru/ruff/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/ruff/package.nix b/pkgs/by-name/ru/ruff/package.nix
index 7f3cd9d43877..8ee326eb5d48 100644
--- a/pkgs/by-name/ru/ruff/package.nix
+++ b/pkgs/by-name/ru/ruff/package.nix
@@ -18,7 +18,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ruff";
-  version = "0.17.4";
+  version = "0.17.7";
 
   __structuredAttrs = true;
 
@@ -26,12 +26,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "astral-sh";
     repo = "ruff";
     tag = finalAttrs.version;
-    hash = "sha256-63UsA1N75qOBkStpaZN7TjPZiZx0LuiL4fzjgVYS3Ek=";
+    hash = "sha256-WnCm1w6Y95FNADuBtFwAEGK/3XMRPmCQAA6gODeOChc=";
   };
 
   cargoBuildFlags = [ "--package=ruff" ];
 
-  cargoHash = "sha256-N+xOMGpz1NIS7ZX/YwmJLCeK3/LEhXPGdUN2bZ7ZFR0=";
+  cargoHash = "sha256-ImsiJL0U/Wz3Gd4JQvQstnxpfBnMyWwQo/VTPOXkNn0=";
 
   nativeBuildInputs = [
     installShellFiles
