From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ente-web: remove surfaceflinger as maintainer
Date: Sun, 13 Apr 2025 00:05:09 +0000
Message-ID: <398238.patch.8c5a7fef851a@nixpkgs.nixlore.dev>
In-Reply-To: <398238@nixpkgs.nixlore.dev>
References: <398238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398238/commits/8c5a7fef851ab739a44b2ddd36e292c3f508ca0d
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/ente-web/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
index ccbc8503386a..04dc3af39c6e 100644
--- a/pkgs/by-name/en/ente-web/package.nix
+++ b/pkgs/by-name/en/ente-web/package.nix
@@ -59,7 +59,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/ente-io/ente/releases";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
-      surfaceflinger
       pinpox
     ];
     platforms = lib.platforms.all;
