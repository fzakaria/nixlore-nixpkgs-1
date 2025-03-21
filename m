From: "Tanya" <tanyaarora1866@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] copilot-language-server: 1.280.0 -> 1.290.0
Date: Fri, 21 Mar 2025 07:57:09 +0000
Message-ID: <391748.patch.b4915b8bb6f2@nixpkgs.nixlore.dev>
In-Reply-To: <391748@nixpkgs.nixlore.dev>
References: <391748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391748/commits/b4915b8bb6f28c989346e62759c13f4659306c98
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated copilot-language-server to 1.290.0
---
 pkgs/by-name/co/copilot-language-server/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
index a19c7e3cee4b..8992b5170307 100644
--- a/pkgs/by-name/co/copilot-language-server/package.nix
+++ b/pkgs/by-name/co/copilot-language-server/package.nix
@@ -50,7 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
