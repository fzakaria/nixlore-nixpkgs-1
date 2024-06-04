From: "Denperidge" <denperidge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] leftwm-theme: nixpkgs-fmt
Date: Tue, 04 Jun 2024 19:29:05 +0000
Message-ID: <317279.patch.7a91546d4f9a@nixpkgs.nixlore.dev>
In-Reply-To: <317279@nixpkgs.nixlore.dev>
References: <317279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317279/commits/7a91546d4f9ad6ef02df11a1a1670c38c4d89fe6
X-GitHub-Login: Denperidge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/leftwm/leftwm-theme/default.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/leftwm/leftwm-theme/default.nix b/pkgs/applications/window-managers/leftwm/leftwm-theme/default.nix
index bf359135cbac..72766731ccd3 100644
--- a/pkgs/applications/window-managers/leftwm/leftwm-theme/default.nix
+++ b/pkgs/applications/window-managers/leftwm/leftwm-theme/default.nix
@@ -31,7 +31,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/leftwm/leftwm-theme";
     license = licenses.bsd3;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ 
+    maintainers = with maintainers; [
       denperidge
     ];
   };
