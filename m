From: "GovanifY" <me@govanify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] imhex: add myself as maintainer
Date: Tue, 18 Feb 2025 03:12:39 +0000
Message-ID: <383001.patch.d218b1fa46c8@nixpkgs.nixlore.dev>
In-Reply-To: <383001@nixpkgs.nixlore.dev>
References: <383001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383001/commits/d218b1fa46c830c8af7c80bb8244053896c0bfc4
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imhex/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/im/imhex/package.nix b/pkgs/by-name/im/imhex/package.nix
index 6039efea9c53..b345d6a776bc 100644
--- a/pkgs/by-name/im/imhex/package.nix
+++ b/pkgs/by-name/im/imhex/package.nix
@@ -137,6 +137,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       kashw2
       cafkafk
+      govanify
     ];
     platforms = with lib.platforms; linux ++ darwin;
   };
