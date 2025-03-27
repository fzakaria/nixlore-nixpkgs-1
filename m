From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tacent: fix tag
Date: Thu, 27 Mar 2025 09:16:34 +0000
Message-ID: <393654.patch.af05cb1ed4d2@nixpkgs.nixlore.dev>
In-Reply-To: <393654@nixpkgs.nixlore.dev>
References: <393654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393654/commits/af05cb1ed4d21ae4989f76cc3e93d3e66862c34f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tacent/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tacent/package.nix b/pkgs/by-name/ta/tacent/package.nix
index a55a4e950426..602e62e1f6fc 100644
--- a/pkgs/by-name/ta/tacent/package.nix
+++ b/pkgs/by-name/ta/tacent/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "bluescan";
     repo = "tacent";
-    tag = finalAttrs.version;
+    tag = "v${finalAttrs.version}";
     hash = "sha256-z8VuJS8OaVw5CeO/udvBEmcURKIy1oWVYUv6Ai8lTI8=";
   };
 
