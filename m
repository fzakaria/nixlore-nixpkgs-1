From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] xfce.mousepad: Enable strictDeps
Date: Fri, 28 Mar 2025 13:47:26 +0000
Message-ID: <394009.patch.9269c51d8d32@nixpkgs.nixlore.dev>
In-Reply-To: <394009@nixpkgs.nixlore.dev>
References: <394009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394009/commits/9269c51d8d3265c8975a832bfd8a69ec824e7231
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/applications/mousepad/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/xfce/applications/mousepad/default.nix b/pkgs/desktops/xfce/applications/mousepad/default.nix
index 98dc771ded7a..3851fdd452d9 100644
--- a/pkgs/desktops/xfce/applications/mousepad/default.nix
+++ b/pkgs/desktops/xfce/applications/mousepad/default.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-6ddPma6B4hNgtILavJFz/wtSzLViABkluZ5BTXpbcEE=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     glib # glib-compile-schemas
     meson
