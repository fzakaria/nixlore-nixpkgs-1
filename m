From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xfce.libxfce4windowing: 4.20.0 -> 4.20.2
Date: Mon, 03 Feb 2025 08:21:30 +0000
Message-ID: <379051.patch.19fdb4320bb1@nixpkgs.nixlore.dev>
In-Reply-To: <379051@nixpkgs.nixlore.dev>
References: <379051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379051/commits/19fdb4320bb183ab563806efdb18f613209c5ffe
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/xfce/libxfce4windowing/-/compare/libxfce4windowing-4.20.0...libxfce4windowing-4.20.2
---
 pkgs/desktops/xfce/core/libxfce4windowing/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/xfce/core/libxfce4windowing/default.nix b/pkgs/desktops/xfce/core/libxfce4windowing/default.nix
index 8dddaf866637..3392ee2a7685 100644
--- a/pkgs/desktops/xfce/core/libxfce4windowing/default.nix
+++ b/pkgs/desktops/xfce/core/libxfce4windowing/default.nix
@@ -16,9 +16,9 @@
 mkXfceDerivation {
   category = "xfce";
   pname = "libxfce4windowing";
-  version = "4.20.0";
+  version = "4.20.2";
 
-  sha256 = "sha256-t/GbsGipc0Ts2tZJaDJBuDF+9XMp8+Trq78NPAuHEpU=";
+  sha256 = "sha256-Xw1hs854K5dZCAYoBMoqJzdSxPRFUYqEpWxg4DLSK5Q=";
 
   nativeBuildInputs = [
     gobject-introspection
