From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] gnome-bluetooth: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:06:44 +0000
Message-ID: <598338.patch.b73aba896fc9@nixpkgs.nixlore.dev>
In-Reply-To: <598338@nixpkgs.nixlore.dev>
References: <598338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598338/commits/b73aba896fc904d35b8ae3895e5d1648b71b29ab
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-bluetooth/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gn/gnome-bluetooth/package.nix b/pkgs/by-name/gn/gnome-bluetooth/package.nix
index 7a7594931921..6815b8cda5a4 100644
--- a/pkgs/by-name/gn/gnome-bluetooth/package.nix
+++ b/pkgs/by-name/gn/gnome-bluetooth/package.nix
@@ -43,6 +43,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-QfIObWF2tyWQr2NVKyMtg/L//dd+z6perzLFpKhvrWQ=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     meson
     ninja
