From: "Jeremy Baxter" <jeremy@baxters.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fcgi: adopt
Date: Sun, 07 Jul 2024 02:28:31 +0000
Message-ID: <325158.patch.9ff3e8659c23@nixpkgs.nixlore.dev>
In-Reply-To: <325158@nixpkgs.nixlore.dev>
References: <325158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325158/commits/9ff3e8659c23edb57bf8914af5cf3c666aff8f3a
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcgi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fc/fcgi/package.nix b/pkgs/by-name/fc/fcgi/package.nix
index 4f82416877ee..62c463b2d2f5 100644
--- a/pkgs/by-name/fc/fcgi/package.nix
+++ b/pkgs/by-name/fc/fcgi/package.nix
@@ -21,5 +21,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = "FastCGI, see LICENSE.TERMS";
     mainProgram = "cgi-fcgi";
     platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ jtbx ];
   };
 })
