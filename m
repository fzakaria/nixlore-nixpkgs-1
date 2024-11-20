From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] u-config-unwrapped: install man page
Date: Wed, 20 Nov 2024 20:12:05 +0000
Message-ID: <357648.patch.a2ad6500bbdf@nixpkgs.nixlore.dev>
In-Reply-To: <357648@nixpkgs.nixlore.dev>
References: <357648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357648/commits/a2ad6500bbdf16dd41dd28f33aeb839dc84b9b19
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/u-/u-config-unwrapped/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/u-/u-config-unwrapped/package.nix b/pkgs/by-name/u-/u-config-unwrapped/package.nix
index f66b719bf769..d876159698a5 100644
--- a/pkgs/by-name/u-/u-config-unwrapped/package.nix
+++ b/pkgs/by-name/u-/u-config-unwrapped/package.nix
@@ -44,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
       runHook preInstall
 
       installBin ${binName}
+      installManPage u-config.1
 
       runHook postInstall
     '';
