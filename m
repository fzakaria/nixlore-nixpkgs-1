From: "Aleksana" <alexander.huang.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/gn/gnome-extension-manager/package.nix
Date: Fri, 22 Nov 2024 19:44:51 +0000
Message-ID: <358236.patch.de04063b023a@nixpkgs.nixlore.dev>
In-Reply-To: <358236@nixpkgs.nixlore.dev>
References: <358236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358236/commits/de04063b023a0cbdf0bec00413c28a94ae0b61a4
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-extension-manager/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gn/gnome-extension-manager/package.nix b/pkgs/by-name/gn/gnome-extension-manager/package.nix
index 05a868dde2d7..02eb300c59ef 100644
--- a/pkgs/by-name/gn/gnome-extension-manager/package.nix
+++ b/pkgs/by-name/gn/gnome-extension-manager/package.nix
@@ -56,6 +56,7 @@ stdenv.mkDerivation rec {
   ];
 
   patches = [
+    # fix black window when opened, remove in next release
     (fetchpatch {
       url = "https://github.com/mjakeman/extension-manager/commit/91d1c42a30e12131dc3c5afd8a709e7db2a95b70.patch";
       hash = "sha256-NtsJeqclUx4L3wbyQ46ZCoo4IKSu4/HoT/FD20xriZ4=";
