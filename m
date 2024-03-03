From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/audio/open-music-kontrollers/mephisto.nix
Date: Sun, 03 Mar 2024 16:38:53 +0000
Message-ID: <293048.patch.f6b8f214772e@nixpkgs.nixlore.dev>
In-Reply-To: <293048@nixpkgs.nixlore.dev>
References: <293048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293048/commits/f6b8f214772e857d4084118af82e69b172e7e440
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/open-music-kontrollers/mephisto.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/open-music-kontrollers/mephisto.nix b/pkgs/applications/audio/open-music-kontrollers/mephisto.nix
index ae12dcdf1994..2328b9979158 100644
--- a/pkgs/applications/audio/open-music-kontrollers/mephisto.nix
+++ b/pkgs/applications/audio/open-music-kontrollers/mephisto.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromSourcehut {
     domain = "open-music-kontrollers.ch";
     owner = "~hp";
-    repo = "mephisto";
+    repo = "mephisto.lv2";
     rev = finalAttrs.version;
     hash = "sha256-ab6OGt1XVgynKNdszzdXwJ/jVKJSzgSmAv6j1U3/va0=";
   };
