From: "ben9986" <38633150+Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marwaita-icons: dontWrapQtApps
Date: Sat, 01 Mar 2025 22:16:24 +0000
Message-ID: <386236.patch.361c15942b21@nixpkgs.nixlore.dev>
In-Reply-To: <386236@nixpkgs.nixlore.dev>
References: <386236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386236/commits/361c15942b21173b1e9bf007c742f6a004fdae51
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/marwaita-icons/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/marwaita-icons/package.nix b/pkgs/by-name/ma/marwaita-icons/package.nix
index 7debe1ed1568..531468767b44 100644
--- a/pkgs/by-name/ma/marwaita-icons/package.nix
+++ b/pkgs/by-name/ma/marwaita-icons/package.nix
@@ -30,6 +30,7 @@ stdenvNoCC.mkDerivation rec {
   ];
 
   dontDropIconThemeCache = true;
+  dontWrapQtApps = true;
 
   # FIXME: https://github.com/darkomarko42/Marwaita-Icons/issues/3
   dontCheckForBrokenSymlinks = true;
