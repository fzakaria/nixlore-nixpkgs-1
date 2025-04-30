From: "Philipp Jungkamp" <p.jungkamp@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libiec61850: Add pjungkamp as maintainer
Date: Wed, 30 Apr 2025 14:48:12 +0000
Message-ID: <403075.patch.2f11a2af9d9a@nixpkgs.nixlore.dev>
In-Reply-To: <403075@nixpkgs.nixlore.dev>
References: <403075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403075/commits/2f11a2af9d9a7e366df6a54705a6c6ead44f5398
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libiec61850/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libiec61850/package.nix b/pkgs/by-name/li/libiec61850/package.nix
index 94261d06dfdb..004aafb1a784 100644
--- a/pkgs/by-name/li/libiec61850/package.nix
+++ b/pkgs/by-name/li/libiec61850/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Open-source library for the IEC 61850 protocols";
     homepage = "https://libiec61850.com/";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ stv0g ];
+    maintainers = with lib.maintainers; [ stv0g pjungkamp ];
     platforms = lib.platforms.unix;
   };
 })
