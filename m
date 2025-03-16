From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c-siphash: add meta.platform
Date: Sun, 16 Mar 2025 00:16:36 +0000
Message-ID: <390259.patch.2771d9f18865@nixpkgs.nixlore.dev>
In-Reply-To: <390259@nixpkgs.nixlore.dev>
References: <390259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390259/commits/2771d9f1886562f6eb431ae4c92087b2a4d8e010
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c-/c-siphash/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/c-/c-siphash/package.nix b/pkgs/by-name/c-/c-siphash/package.nix
index 442d863c710c..1daf05d9ba78 100644
--- a/pkgs/by-name/c-/c-siphash/package.nix
+++ b/pkgs/by-name/c-/c-siphash/package.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation rec {
       asl20
       lgpl2Plus
     ];
+    platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ qbisi ];
   };
 }
