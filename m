From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "libreoffice: Add meta.mainProgram"
Date: Tue, 30 Jul 2024 19:13:33 +0000
Message-ID: <331143.patch.2df75667344d@nixpkgs.nixlore.dev>
In-Reply-To: <331143@nixpkgs.nixlore.dev>
References: <331143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331143/commits/2df75667344d8e359436b17c7c156c39e68d00b1
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 02f1815436f5548392ace9693e28848ff79ecce7.
---
 pkgs/applications/office/libreoffice/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index d5d48219beb7..a0b7ed3f5240 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -644,6 +644,5 @@ in stdenv.mkDerivation (finalAttrs: {
     license = licenses.lgpl3;
     maintainers = with maintainers; [ raskin ];
     platforms = platforms.linux;
-    mainProgram = "libreoffice";
   };
 })
