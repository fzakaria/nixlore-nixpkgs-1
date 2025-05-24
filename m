From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kohighlights: remove redundant lib.platforms
Date: Sat, 24 May 2025 02:43:14 +0000
Message-ID: <410382.patch.2a42399a8c6a@nixpkgs.nixlore.dev>
In-Reply-To: <410382@nixpkgs.nixlore.dev>
References: <410382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410382/commits/2a42399a8c6a55bea92bcc9e4c5dbd583fa783c7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 471cff20d4d952c5ec8490bf0096ae9aab73f473)
---
 pkgs/by-name/ko/kohighlights/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ko/kohighlights/package.nix b/pkgs/by-name/ko/kohighlights/package.nix
index 857cbfe405d2..5f5a244319fb 100644
--- a/pkgs/by-name/ko/kohighlights/package.nix
+++ b/pkgs/by-name/ko/kohighlights/package.nix
@@ -75,6 +75,5 @@ python3Packages.buildPythonApplication rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dtomvan ];
     mainProgram = "KoHighlights";
-    platforms = lib.platforms.all;
   };
 }
