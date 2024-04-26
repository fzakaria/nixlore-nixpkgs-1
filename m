From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/29] Attempt to fix maintainers error
Date: Fri, 26 Apr 2024 21:49:02 +0000
Message-ID: <307074.patch.2f70fa29413c@nixpkgs.nixlore.dev>
In-Reply-To: <307074@nixpkgs.nixlore.dev>
References: <307074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307074/commits/2f70fa29413c71b7e2a512d451aa851c854bba60
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/temp-throttle/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/temp-throttle/package.nix b/pkgs/by-name/te/temp-throttle/package.nix
index 9c1a3cd8181c..cb7c96f7e8b3 100644
--- a/pkgs/by-name/te/temp-throttle/package.nix
+++ b/pkgs/by-name/te/temp-throttle/package.nix
@@ -26,7 +26,6 @@ in stdenv.mkDerivation {
     mainProgram = "temp-throttle";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ Sepero ];
+    maintainers = [ lib.maintainers.Sepero ];
   };
 }
-
