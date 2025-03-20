From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] cosmic-applets: add HeitorAugustoLN as a maintainer
Date: Thu, 20 Mar 2025 09:26:30 +0000
Message-ID: <391521.patch.3e755e51226f@nixpkgs.nixlore.dev>
In-Reply-To: <391521@nixpkgs.nixlore.dev>
References: <391521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391521/commits/3e755e51226fc951509111d2e4b53105b45a89f8
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-applets/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/cosmic-applets/package.nix b/pkgs/by-name/co/cosmic-applets/package.nix
index 93c17cb20066..1e90f3996d66 100644
--- a/pkgs/by-name/co/cosmic-applets/package.nix
+++ b/pkgs/by-name/co/cosmic-applets/package.nix
@@ -80,6 +80,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       qyliss
       nyabinary
+      HeitorAugustoLN
     ];
     platforms = lib.platforms.linux;
   };
