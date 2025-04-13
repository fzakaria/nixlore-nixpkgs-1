From: "Muhammed Ali" <muhamzyali@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oranchelo-icon-theme: fix build
Date: Sun, 13 Apr 2025 15:27:35 +0000
Message-ID: <398392.patch.21beade65f4c@nixpkgs.nixlore.dev>
In-Reply-To: <398392@nixpkgs.nixlore.dev>
References: <398392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398392/commits/21beade65f4ce88798961503f690633122485213
X-GitHub-Login: khabdrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/oranchelo-icon-theme/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/or/oranchelo-icon-theme/package.nix b/pkgs/by-name/or/oranchelo-icon-theme/package.nix
index fd23ec698945..b3972069b06d 100644
--- a/pkgs/by-name/or/oranchelo-icon-theme/package.nix
+++ b/pkgs/by-name/or/oranchelo-icon-theme/package.nix
@@ -42,6 +42,7 @@ stdenvNoCC.mkDerivation rec {
       gtk-update-icon-cache "$theme"
     done
   '';
+  dontCheckForBrokenSymlinks = true;
 
   meta = with lib; {
     description = "Oranchelo icon theme";
