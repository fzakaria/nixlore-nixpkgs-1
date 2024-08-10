From: "sugar" <sugar@sylveon.social>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] snes9x: add sugar700 to maintainer list
Date: Sat, 10 Aug 2024 12:32:30 +0000
Message-ID: <333672.patch.93ff6d1bb934@nixpkgs.nixlore.dev>
In-Reply-To: <333672@nixpkgs.nixlore.dev>
References: <333672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333672/commits/93ff6d1bb93440dd9d8f3947d49873fb2b459cac
X-GitHub-Login: sugar700-old
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snes9x/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sn/snes9x/package.nix b/pkgs/by-name/sn/snes9x/package.nix
index 6ec18abc50ec..1888a2df4186 100644
--- a/pkgs/by-name/sn/snes9x/package.nix
+++ b/pkgs/by-name/sn/snes9x/package.nix
@@ -134,6 +134,7 @@ stdenv.mkDerivation (finalAttrs: {
         AndersonTorres
         qknight
         thiagokokada
+        sugar700
       ];
       platforms = lib.platforms.unix;
       broken = (withGtk && stdenv.isDarwin);
