From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cosmic-icons: remove `with lib` from meta
Date: Tue, 25 Feb 2025 17:48:38 +0000
Message-ID: <385069.patch.e19e8d32540c@nixpkgs.nixlore.dev>
In-Reply-To: <385069@nixpkgs.nixlore.dev>
References: <385069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385069/commits/e19e8d32540c97892521e8f3582951c9cb2706e0
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-icons/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-icons/package.nix b/pkgs/by-name/co/cosmic-icons/package.nix
index 75acfc9f88e6..bc883123b66a 100644
--- a/pkgs/by-name/co/cosmic-icons/package.nix
+++ b/pkgs/by-name/co/cosmic-icons/package.nix
@@ -40,12 +40,12 @@ stdenvNoCC.mkDerivation {
     ];
   };
 
-  meta = with lib; {
+  meta = {
     description = "System76 Cosmic icon theme for Linux";
     homepage = "https://github.com/pop-os/cosmic-icons";
-    license = with licenses; [
+    license = with lib.licenses; [
       cc-by-sa-40
     ];
-    maintainers = with maintainers; [ a-kenji ];
+    maintainers = with lib.maintainers; [ a-kenji ];
   };
 }
