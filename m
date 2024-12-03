From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlprop: remove sebtm as maintainer
Date: Tue, 03 Dec 2024 19:10:45 +0000
Message-ID: <361528.patch.f1804e27b73e@nixpkgs.nixlore.dev>
In-Reply-To: <361528@nixpkgs.nixlore.dev>
References: <361528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361528/commits/f1804e27b73ecb941270310e3d6c304e2e0108ba
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wlprop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wl/wlprop/package.nix b/pkgs/by-name/wl/wlprop/package.nix
index bec633dc60fc..f46a9a965533 100644
--- a/pkgs/by-name/wl/wlprop/package.nix
+++ b/pkgs/by-name/wl/wlprop/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     description = "Xprop clone for wlroots based compositors";
     homepage = "https://gist.github.com/crispyricepc/f313386043395ff06570e02af2d9a8e0";
     license = licenses.mit;
-    maintainers = with maintainers; [ sebtm ];
+    maintainers = with maintainers; [];
     platforms = platforms.linux;
     mainProgram = "wlprop";
   };
