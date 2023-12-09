From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mpvScripts.{acompressor, auto{crop,deint,load}}: Point homepage to the appropriate version
Date: Sat, 09 Dec 2023 15:34:53 +0000
Message-ID: <273155.patch.f5db99998c32@nixpkgs.nixlore.dev>
In-Reply-To: <273155@nixpkgs.nixlore.dev>
References: <273155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273155/commits/f5db99998c321aecb48167f8fd6060cba58d57d9
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/mpv.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/mpv/scripts/mpv.nix b/pkgs/applications/video/mpv/scripts/mpv.nix
index b2713943981f..e8bf87b96564 100644
--- a/pkgs/applications/video/mpv/scripts/mpv.nix
+++ b/pkgs/applications/video/mpv/scripts/mpv.nix
@@ -11,7 +11,7 @@ let mkBuiltin = name: args:
 
     meta = with lib; {
       inherit (mpv-unwrapped.meta) license;
-      homepage = "https://github.com/mpv-player/mpv/blob/master/${scriptPath}";
+      homepage = "https://github.com/mpv-player/mpv/blob/v${version}/${scriptPath}";
     };
   } args);
 
