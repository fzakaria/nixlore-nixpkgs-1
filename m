From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ultrastardx: set meta.platforms
Date: Sat, 02 Mar 2024 22:55:57 +0000
Message-ID: <292902.patch.2d91f2793462@nixpkgs.nixlore.dev>
In-Reply-To: <292902@nixpkgs.nixlore.dev>
References: <292902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292902/commits/2d91f27934628401fda063eef38cf4c73e09d4d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ultrastardx/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/ultrastardx/default.nix b/pkgs/games/ultrastardx/default.nix
index dca5e7f35395..fc80dec99378 100644
--- a/pkgs/games/ultrastardx/default.nix
+++ b/pkgs/games/ultrastardx/default.nix
@@ -82,5 +82,6 @@ in stdenv.mkDerivation rec {
     description = "Free and open source karaoke game";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ Profpatsch ];
+    platforms = platforms.linux;
   };
 }
