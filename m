From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pinentry: rename gnome2 alias to gnome3
Date: Mon, 11 Mar 2024 10:10:10 +0000
Message-ID: <294937.patch.64f214390177@nixpkgs.nixlore.dev>
In-Reply-To: <294937@nixpkgs.nixlore.dev>
References: <294937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294937/commits/64f214390177bf575ef930316c4bd5ba744613e3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index aa63c5a82232..391d540a46d1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -907,11 +907,11 @@ mapAliases ({
   pinentry = pinentry-all // {
     curses = pinentry-curses;
     emacs = pinentry-emacs;
-    gnome2 = pinentry-gnome3;
+    gnome3 = pinentry-gnome3;
     gtk2 = pinentry-gtk2;
     qt = pinentry-qt;
     tty = pinentry-tty;
-    flavors = [ "curses" "emacs" "gnome2" "gtk2" "qt" "tty" ];
+    flavors = [ "curses" "emacs" "gnome3" "gtk2" "qt" "tty" ];
   }; # added 2024-01-15
   pinentry_curses = throw "'pinentry_curses' has been renamed to/replaced by 'pinentry-curses'"; # Converted to throw 2023-09-10
   pinentry_emacs = throw "'pinentry_emacs' has been renamed to/replaced by 'pinentry-emacs'"; # Converted to throw 2023-09-10
