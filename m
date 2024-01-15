From: "Asmir A" <asmir.abdulahovic@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] viber: remove QT_QPA_PLATFORM preset
Date: Mon, 15 Jan 2024 22:28:21 +0000
Message-ID: <281230.patch.5b1a4db38089@nixpkgs.nixlore.dev>
In-Reply-To: <281230@nixpkgs.nixlore.dev>
References: <281230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281230/commits/5b1a4db380895db273f1a7809b34ee1758c4478e
X-GitHub-Login: asmir-abdulahovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/instant-messengers/viber/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/viber/default.nix b/pkgs/applications/networking/instant-messengers/viber/default.nix
index 3804d98040f8..394c2434a6a2 100644
--- a/pkgs/applications/networking/instant-messengers/viber/default.nix
+++ b/pkgs/applications/networking/instant-messengers/viber/default.nix
@@ -126,7 +126,6 @@ stdenv.mkDerivation {
 
     # qt.conf is not working, so override everything using environment variables
     wrapProgram $out/opt/viber/Viber \
-      --set QT_QPA_PLATFORM "xcb" \
       --set QT_PLUGIN_PATH "$out/opt/viber/plugins" \
       --set QT_XKB_CONFIG_ROOT "${xorg.xkeyboardconfig}/share/X11/xkb" \
       --set QTCOMPOSE "${xorg.libX11.out}/share/X11/locale" \
