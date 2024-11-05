From: "SharzyL" <me@sharzy.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dropbox: add missing libXmu to targetPkgs
Date: Tue, 05 Nov 2024 11:06:58 +0000
Message-ID: <353796.patch.3e4830f63647@nixpkgs.nixlore.dev>
In-Reply-To: <353796@nixpkgs.nixlore.dev>
References: <353796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353796/commits/3e4830f63647fcb30b4e614293b332513b07b264
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/dropbox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index 158f41abe207..b2dbd5ac13d2 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -42,7 +42,7 @@ buildFHSEnv {
   unsharePid = false;
 
   targetPkgs = pkgs: with pkgs; with xorg; [
-    libICE libSM libX11 libXcomposite libXdamage libXext libXfixes libXrender
+    libICE libSM libX11 libXcomposite libXdamage libXext libXfixes libXrender libXmu
     libXxf86vm libGL libxcb xkeyboardconfig
     curl dbus firefox-bin fontconfig freetype gcc glib gnutar libxml2 libxslt
     procps zlib mesa libxshmfence libpthreadstubs libappindicator
