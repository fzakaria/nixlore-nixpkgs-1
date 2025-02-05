From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustdesk-flutter: add pipewire gstreame plugin
Date: Wed, 05 Feb 2025 12:15:43 +0000
Message-ID: <379587.patch.2f05c58320ac@nixpkgs.nixlore.dev>
In-Reply-To: <379587@nixpkgs.nixlore.dev>
References: <379587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379587/commits/2f05c58320ac3d849e29cb10434f058efeff336b
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustdesk-flutter/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
index 2b0e553d1609..6004513d2f4f 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/package.nix
+++ b/pkgs/by-name/ru/rustdesk-flutter/package.nix
@@ -24,6 +24,7 @@
   rustc,
   rustfmt,
   xdotool,
+  pipewire,
 }:
 let
 
@@ -146,6 +147,7 @@ flutter319.buildFlutterApplication rec {
     libva
     libvdpau
     libvpx
+    pipewire
     libxkbcommon
     libyuv
     pam
