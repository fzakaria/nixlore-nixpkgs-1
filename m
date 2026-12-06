From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] libgnomekbd: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:06:43 +0000
Message-ID: <598338.patch.f0c0063273d0@nixpkgs.nixlore.dev>
In-Reply-To: <598338@nixpkgs.nixlore.dev>
References: <598338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598338/commits/f0c0063273d04eb87de2c7964cf3f4c412731751
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgnomekbd/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libgnomekbd/package.nix b/pkgs/by-name/li/libgnomekbd/package.nix
index 8d495cfe59c7..17b136456efc 100644
--- a/pkgs/by-name/li/libgnomekbd/package.nix
+++ b/pkgs/by-name/li/libgnomekbd/package.nix
@@ -27,6 +27,9 @@ stdenv.mkDerivation rec {
     sha256 = "ItxZVm1zwAZTUPWpc0DmLsx7CMTfGRg4BLuL4kyP6HA=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     meson
     ninja
