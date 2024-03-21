From: "reedrw" <mrnitsuj1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] i3lock-fancy: add reedrw as maintainer
Date: Thu, 21 Mar 2024 22:37:33 +0000
Message-ID: <297859.patch.5e9ce01f9b58@nixpkgs.nixlore.dev>
In-Reply-To: <297859@nixpkgs.nixlore.dev>
References: <297859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297859/commits/5e9ce01f9b583b4deee3994072c5f7d5a16e1b77
X-GitHub-Login: reedrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/lock-fancy.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/i3/lock-fancy.nix b/pkgs/applications/window-managers/i3/lock-fancy.nix
index 7983cc135c14..a66e52bc40b0 100644
--- a/pkgs/applications/window-managers/i3/lock-fancy.nix
+++ b/pkgs/applications/window-managers/i3/lock-fancy.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation {
   meta = with lib; {
     description = "i3lock is a bash script that takes a screenshot of the desktop, blurs the background and adds a lock icon and text";
     homepage = "https://github.com/meskarune/i3lock-fancy";
-    maintainers = [ ];
+    maintainers = [ maintainers.reedrw ];
     mainProgram = "i3lock-fancy";
     license = licenses.mit;
     platforms = platforms.linux;
