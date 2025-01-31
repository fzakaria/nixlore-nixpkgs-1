From: "lyranico" <lyranico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nfd: set withWebSocket default false
Date: Fri, 31 Jan 2025 16:16:49 +0000
Message-ID: <378308.patch.67f541f7e7ca@nixpkgs.nixlore.dev>
In-Reply-To: <378308@nixpkgs.nixlore.dev>
References: <378308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378308/commits/67f541f7e7ca2ab91311f5917f7e220bbe56b8c5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nfd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nf/nfd/package.nix b/pkgs/by-name/nf/nfd/package.nix
index 9b43e82ce16b..7909714ab904 100644
--- a/pkgs/by-name/nf/nfd/package.nix
+++ b/pkgs/by-name/nf/nfd/package.nix
@@ -12,7 +12,7 @@
   wafHook,
   websocketpp,
   withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
-  withWebSocket ? true,
+  withWebSocket ? false,
 }:
 
 stdenv.mkDerivation rec {
