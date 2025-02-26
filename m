From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] cosmic-store: add HeitorAugustoLN as a maintainer
Date: Wed, 26 Feb 2025 20:41:15 +0000
Message-ID: <385376.patch.27c74b5dc578@nixpkgs.nixlore.dev>
In-Reply-To: <385376@nixpkgs.nixlore.dev>
References: <385376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385376/commits/27c74b5dc5789ac6251e44eef2be32a6b497b69b
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-store/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/cosmic-store/package.nix b/pkgs/by-name/co/cosmic-store/package.nix
index 7c3d15f9ef9a..5bdb361b21ec 100644
--- a/pkgs/by-name/co/cosmic-store/package.nix
+++ b/pkgs/by-name/co/cosmic-store/package.nix
@@ -73,6 +73,7 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [
       ahoneybun
       nyabinary
+      HeitorAugustoLN
     ];
     platforms = lib.platforms.linux;
   };
