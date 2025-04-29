From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kohighlights: remove redundant lib.platforms
Date: Tue, 29 Apr 2025 21:04:25 +0000
Message-ID: <402909.patch.471cff20d4d9@nixpkgs.nixlore.dev>
In-Reply-To: <402909@nixpkgs.nixlore.dev>
References: <402909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402909/commits/471cff20d4d952c5ec8490bf0096ae9aab73f473
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
