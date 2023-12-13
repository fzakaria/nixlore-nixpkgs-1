From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] obconf: remove unnecessary buildInputs
Date: Wed, 13 Dec 2023 14:26:54 +0000
Message-ID: <273983.patch.51ced7052281@nixpkgs.nixlore.dev>
In-Reply-To: <273983@nixpkgs.nixlore.dev>
References: <273983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273983/commits/51ced7052281ec51b966c801311ffc56a054ae10
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/obconf/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/tools/X11/obconf/default.nix b/pkgs/tools/X11/obconf/default.nix
index f4f9fd433fde..f7c435c8135e 100644
--- a/pkgs/tools/X11/obconf/default.nix
+++ b/pkgs/tools/X11/obconf/default.nix
@@ -5,8 +5,6 @@
 , pkg-config
 , wrapGAppsHook
 , gtk3
-, imlib2
-, libSM
 , libstartup_notification
 , libxml2
 , openbox
@@ -30,8 +28,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     gtk3
-    imlib2
-    libSM
     libstartup_notification
     libxml2
     openbox
