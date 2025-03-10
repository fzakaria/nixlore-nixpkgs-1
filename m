From: "joyfulcat" <121145249+joyfulcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] Update pkgs/applications/networking/browsers/waterfox/default.nix
Date: Mon, 10 Mar 2025 13:07:47 +0000
Message-ID: <388679.patch.141b1057beb4@nixpkgs.nixlore.dev>
In-Reply-To: <388679@nixpkgs.nixlore.dev>
References: <388679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388679/commits/141b1057beb422df9d3c7513292c817ce6c7d72b
X-GitHub-Login: joyfulcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/applications/networking/browsers/waterfox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/waterfox/default.nix b/pkgs/applications/networking/browsers/waterfox/default.nix
index f2addda64c6c..08507e1ce1c4 100644
--- a/pkgs/applications/networking/browsers/waterfox/default.nix
+++ b/pkgs/applications/networking/browsers/waterfox/default.nix
@@ -130,8 +130,8 @@ stdenv.mkDerivation rec {
     pciutils # Added here
   ];
 
-  dontBuild = true;
   dontConfigure = true;
+  dontBuild = true;
 
   installPhase = ''
     runHook preInstall
