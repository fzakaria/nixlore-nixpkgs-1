From: "cinnamonpancake" <130177017+cinnamonpancake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf: remove redundant build flag that reveals "LibreWolf" in the user agent string when resistFingerprinting is disabled
Date: Wed, 19 Jun 2024 18:06:00 +0000
Message-ID: <321083.patch.d432fc39ff65@nixpkgs.nixlore.dev>
In-Reply-To: <321083@nixpkgs.nixlore.dev>
References: <321083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321083/commits/d432fc39ff65f0f9945836f21e0db9794e7d6d8a
X-GitHub-Login: raininthemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/librewolf/librewolf.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/librewolf/librewolf.nix b/pkgs/applications/networking/browsers/librewolf/librewolf.nix
index bb35d92a3d62..e662874dc05f 100644
--- a/pkgs/applications/networking/browsers/librewolf/librewolf.nix
+++ b/pkgs/applications/networking/browsers/librewolf/librewolf.nix
@@ -10,7 +10,6 @@ rec {
 
   extraConfigureFlags = [
     "--with-app-name=librewolf"
-    "--with-app-basename=LibreWolf"
     "--with-unsigned-addon-scopes=app,system"
   ];
 
