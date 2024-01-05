From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] labwc-tweaks: add maintainer
Date: Fri, 05 Jan 2024 18:47:33 +0000
Message-ID: <278985.patch.991c4fb907ce@nixpkgs.nixlore.dev>
In-Reply-To: <278985@nixpkgs.nixlore.dev>
References: <278985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278985/commits/991c4fb907ceb2b48ca9787fa9f12fa0b3fa202a
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/labwc-tweaks/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/labwc-tweaks/package.nix b/pkgs/by-name/la/labwc-tweaks/package.nix
index 29d4462e49df..fee5d5927a1c 100644
--- a/pkgs/by-name/la/labwc-tweaks/package.nix
+++ b/pkgs/by-name/la/labwc-tweaks/package.nix
@@ -48,6 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "labwc-tweaks";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ romildo ];
+    maintainers = with lib.maintainers; [ AndersonTorres romildo ];
   };
 })
