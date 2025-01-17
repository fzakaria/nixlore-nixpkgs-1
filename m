From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] {envision-unwrapped, envision}: add txkyel as maintainer
Date: Fri, 17 Jan 2025 18:21:17 +0000
Message-ID: <374602.patch.0a1626c1f1fb@nixpkgs.nixlore.dev>
In-Reply-To: <374602@nixpkgs.nixlore.dev>
References: <374602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374602/commits/0a1626c1f1fb43ba094302ce4ef24468cb0e9b4b
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envision-unwrapped/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/en/envision-unwrapped/package.nix b/pkgs/by-name/en/envision-unwrapped/package.nix
index 25e8ddf3dbe3..8f77829a7ea9 100644
--- a/pkgs/by-name/en/envision-unwrapped/package.nix
+++ b/pkgs/by-name/en/envision-unwrapped/package.nix
@@ -112,6 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       pandapip1
       Scrumplex
+      txkyel
     ];
     platforms = lib.platforms.linux;
   };
