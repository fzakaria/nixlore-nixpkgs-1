From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] nixos/doc: fixup startx chapter
Date: Thu, 13 Mar 2025 03:20:14 +0000
Message-ID: <389421.patch.3aa1a0695cf2@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/3aa1a0695cf240a12a63ed1b6ea5d3493eeeb320
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/x-windows.chapter.md | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/configuration/x-windows.chapter.md b/nixos/doc/manual/configuration/x-windows.chapter.md
index 7adf321f2b06..da8f59d140e0 100644
--- a/nixos/doc/manual/configuration/x-windows.chapter.md
+++ b/nixos/doc/manual/configuration/x-windows.chapter.md
@@ -117,7 +117,7 @@ using lightdm for a user `alice`:
 ## Running X without a display manager  {#sec-x11-startx}
 
 It is possible to avoid a display manager entirely and starting the X server
-manually from a virtual terminal. Add to your configuration
+manually from a virtual terminal. Add to your configuration:
 ```nix
 {
   services.xserver.displayManager.startx = {
@@ -130,7 +130,9 @@ then you can start the X server with the `startx` command.
 
 The second option will generate a base `xinitrc` script that will run your
 window manager and set up the systemd user session.
-You can extend the script using the [extraCommands](#opt-services.xserver.displayManager.startx.extraCommands) for example:
+You can extend the script using the
+[extraCommands](#opt-services.xserver.displayManager.startx.extraCommands)
+option, for example:
 ```nix
 {
   services.xserver.displayManager.startx = {
@@ -146,7 +148,7 @@ You can extend the script using the [extraCommands](#opt-services.xserver.displa
 or, alternatively, you can write your own from scratch in `~/.xinitrc`.
 
 In this case, remember you're responsible for starting the window manager, for
-example
+example:
 ```shell
 sxhkd &
 bspwm &
