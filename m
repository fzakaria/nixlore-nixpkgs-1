From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] networkmanagerapplet: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:08:38 +0000
Message-ID: <600995.patch.54cf3e8e9fe3@nixpkgs.nixlore.dev>
In-Reply-To: <600995@nixpkgs.nixlore.dev>
References: <600995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600995/commits/54cf3e8e9fe3bf2e6f64ec1ec022be01cd45211d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/networkmanagerapplet/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ne/networkmanagerapplet/package.nix b/pkgs/by-name/ne/networkmanagerapplet/package.nix
index 5651428171bc..58adb9f15d78 100644
--- a/pkgs/by-name/ne/networkmanagerapplet/package.nix
+++ b/pkgs/by-name/ne/networkmanagerapplet/package.nix
@@ -60,6 +60,9 @@ stdenv.mkDerivation rec {
     adwaita-icon-theme
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     meson
     ninja
