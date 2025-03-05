From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matrix-authentication-service: add meta.platforms, limit to linux
Date: Wed, 05 Mar 2025 11:30:56 +0000
Message-ID: <387274.patch.175d38b0d116@nixpkgs.nixlore.dev>
In-Reply-To: <387274@nixpkgs.nixlore.dev>
References: <387274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387274/commits/175d38b0d116cc86c6b36fd63a2fee9e0fc7960c
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matrix-authentication-service/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/matrix-authentication-service/package.nix b/pkgs/by-name/ma/matrix-authentication-service/package.nix
index d3ea2b2bf12a..5d8bcd093f31 100644
--- a/pkgs/by-name/ma/matrix-authentication-service/package.nix
+++ b/pkgs/by-name/ma/matrix-authentication-service/package.nix
@@ -103,6 +103,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/element-hq/matrix-authentication-service/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ teutat3s ];
+    platforms = lib.platforms.linux;
     mainProgram = "mas-cli";
   };
 })
