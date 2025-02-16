From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] droidcam-obs: add NotAShelf to maintainers
Date: Sun, 16 Feb 2025 13:26:22 +0000
Message-ID: <382559.patch.b75edecb799b@nixpkgs.nixlore.dev>
In-Reply-To: <382559@nixpkgs.nixlore.dev>
References: <382559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382559/commits/b75edecb799b9529a35c650dee81b51573821adf
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/droidcam-obs/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix b/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix
index 87ca4a0a0ad3..07b8110070fc 100644
--- a/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "DroidCam OBS";
     homepage = "https://github.com/dev47apps/droidcam-obs-plugin";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ ulrikstrid ];
+    maintainers = with lib.maintainers; [ NotAShelf ];
     platforms = lib.platforms.linux;
   };
 })
