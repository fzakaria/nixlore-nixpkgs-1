From: "Pavel Sobolev" <paveloomm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] advanced-scene-switcher: remove `paveloom` from maintainers
Date: Sat, 13 Jan 2024 16:03:55 +0000
Message-ID: <280761.patch.7530777b72ba@nixpkgs.nixlore.dev>
In-Reply-To: <280761@nixpkgs.nixlore.dev>
References: <280761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280761/commits/7530777b72ba12d9636a633fb782d32782493877
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../obs-studio/plugins/advanced-scene-switcher/default.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix b/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix
index aee37b4b06d1..7f910847da5e 100644
--- a/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix
@@ -72,6 +72,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/WarmUpTill/SceneSwitcher";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ paveloom ];
+    maintainers = with maintainers; [ ];
   };
 }
