From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] i3: restrict platforms to unix
Date: Tue, 12 Nov 2024 14:12:18 +0000
Message-ID: <355441.patch.251c9817f465@nixpkgs.nixlore.dev>
In-Reply-To: <355441@nixpkgs.nixlore.dev>
References: <355441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355441/commits/251c9817f4655ccfb1975dbab8d3b8e5bf4aab42
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/i3/default.nix b/pkgs/applications/window-managers/i3/default.nix
index d5f7211b51e4..6f233314e9c1 100644
--- a/pkgs/applications/window-managers/i3/default.nix
+++ b/pkgs/applications/window-managers/i3/default.nix
@@ -154,7 +154,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     mainProgram = "i3";
     license = lib.licenses.bsd3;
-    platforms = lib.platforms.all;
+    platforms = lib.platforms.unix;
 
     longDescription = ''
       A tiling window manager primarily targeted at advanced users and
