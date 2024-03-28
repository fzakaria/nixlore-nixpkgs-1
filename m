From: "joshlupo" <93222645+joshlupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] session-desktop: file desktop exec path
Date: Thu, 28 Mar 2024 20:41:19 +0000
Message-ID: <299830.patch.7959272c13e3@nixpkgs.nixlore.dev>
In-Reply-To: <299830@nixpkgs.nixlore.dev>
References: <299830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299830/commits/7959272c13e32a55748817fd02acc2a3053e93c3
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/session-desktop/default.nix   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/session-desktop/default.nix b/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
index 4e8ed9bd0c6c..a27296711906 100644
--- a/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
@@ -33,7 +33,7 @@ stdenvNoCC.mkDerivation {
       name = "Session";
       desktopName = "Session";
       comment = "Onion routing based messenger";
-      exec = "${appimage}/bin/session-desktop-${version}";
+      exec = "session-desktop";
       icon = "${appimage-contents}/session-desktop.png";
       terminal = false;
       type = "Application";
