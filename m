From: "Purin" <118902463+Dylouwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
Date: Thu, 03 Apr 2025 07:59:56 +0000
Message-ID: <395691.patch.866084303a3c@nixpkgs.nixlore.dev>
In-Reply-To: <395691@nixpkgs.nixlore.dev>
References: <395691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395691/commits/866084303a3c4ab036d2f8bfb65830d261617403
X-GitHub-Login: Dylouwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Tom van Dijk <18gatenmaker6@gmail.com>
---
 pkgs/by-name/mo/modrinth-app-unwrapped/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
index 65f242260dea..6731686e16c8 100644
--- a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
+++ b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
@@ -17,7 +17,6 @@
 
 let
   pnpm = pnpm_9;
-
 in
 rustPlatform.buildRustPackage rec {
   pname = "modrinth-app-unwrapped";
