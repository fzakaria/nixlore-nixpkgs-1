From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] xfce.xfce4-mpc-plugin: Enable strictDeps
Date: Thu, 22 May 2025 15:33:00 +0000
Message-ID: <409803.patch.49a720663dbc@nixpkgs.nixlore.dev>
In-Reply-To: <409803@nixpkgs.nixlore.dev>
References: <409803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409803/commits/49a720663dbc43f4b453199f69a437258b3423e9
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/panel-plugins/xfce4-mpc-plugin/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-mpc-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-mpc-plugin/default.nix
index 14bc1ffdbeb2..38ef33ee1a0a 100644
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-mpc-plugin/default.nix
+++ b/pkgs/desktops/xfce/panel-plugins/xfce4-mpc-plugin/default.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-3uW8wFZrotyVucO0yt1eizuyeYpUoqjYZScIkV/kXVA=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     gettext
     meson
