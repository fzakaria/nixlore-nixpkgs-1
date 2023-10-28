From: "Loke Gustafsson" <lokegustafsson@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxqt-openssh-askpass: explicit `meta.mainProgram`
Date: Sat, 28 Oct 2023 23:11:06 +0000
Message-ID: <264054.patch.8f1f42449333@nixpkgs.nixlore.dev>
In-Reply-To: <264054@nixpkgs.nixlore.dev>
References: <264054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264054/commits/8f1f42449333fb1250dd287498282e52d8e12695
X-GitHub-Login: lokegustafsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes the deprecation warning when evaluating this derivation.
---
 pkgs/desktops/lxqt/lxqt-openssh-askpass/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/desktops/lxqt/lxqt-openssh-askpass/default.nix b/pkgs/desktops/lxqt/lxqt-openssh-askpass/default.nix
index a14cbd7da243..e009597b3b03 100644
--- a/pkgs/desktops/lxqt/lxqt-openssh-askpass/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-openssh-askpass/default.nix
@@ -47,5 +47,6 @@ mkDerivation rec {
     license = licenses.lgpl21Plus;
     platforms = platforms.linux;
     maintainers = teams.lxqt.members;
+    mainProgram = "lxqt-openssh-askpass";
   };
 }
