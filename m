From: "yottanami" <yottanami@gnu.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] platformio: add udev to dependencies
Date: Mon, 17 Jun 2024 21:06:13 +0000
Message-ID: <320613.patch.0ba947ba44fc@nixpkgs.nixlore.dev>
In-Reply-To: <320613@nixpkgs.nixlore.dev>
References: <320613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320613/commits/0ba947ba44fc17c7cc94be2374dbfb939900cecd
X-GitHub-Login: yottanami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/embedded/platformio/chrootenv.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/embedded/platformio/chrootenv.nix b/pkgs/development/embedded/platformio/chrootenv.nix
index 6e99c78dfdfe..50be791a951e 100644
--- a/pkgs/development/embedded/platformio/chrootenv.nix
+++ b/pkgs/development/embedded/platformio/chrootenv.nix
@@ -11,6 +11,7 @@ let
       git
       xdg-user-dirs
       ncurses
+      udev
     ]) ++ (with python.pkgs; [
       python
       setuptools
