From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodi: Add meta.mainProgram
Date: Fri, 26 Jul 2024 16:16:36 +0000
Message-ID: <330207.patch.876f697a145b@nixpkgs.nixlore.dev>
In-Reply-To: <330207@nixpkgs.nixlore.dev>
References: <330207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330207/commits/876f697a145bbaae1920bdf786d516e8f4020744
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So users can leverage `lib.getExe` on Kodi.
---
 pkgs/applications/video/kodi/unwrapped.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index 4c6b158b323a..d3fdd0d054b2 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -261,5 +261,6 @@ in stdenv.mkDerivation (finalAttrs: {
       license     = licenses.gpl2Plus;
       platforms   = platforms.linux;
       maintainers = teams.kodi.members;
+      mainProgram = "kodi";
     };
 })
