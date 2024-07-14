From: "Jorge Javier Araya Navarro" <jorge@esavara.cr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] obs-studio-plugins.obs-source-record: add maintainer shackra
Date: Sun, 14 Jul 2024 04:40:16 +0000
Message-ID: <327012.patch.b39d7984c146@nixpkgs.nixlore.dev>
In-Reply-To: <327012@nixpkgs.nixlore.dev>
References: <327012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327012/commits/b39d7984c14626ef0c10f89451b48758d9c3c729
X-GitHub-Login: elzorrorebelde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/obs-source-record.nix           | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-source-record.nix b/pkgs/applications/video/obs-studio/plugins/obs-source-record.nix
index 133115af26a5..23cc300d7f70 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-source-record.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-source-record.nix
@@ -31,7 +31,10 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "OBS Studio plugin to make sources available to record via a filter";
     homepage = "https://github.com/exeldro/obs-source-record";
-    maintainers = with maintainers; [ robbins ];
+    maintainers = with maintainers; [
+      robbins
+      shackra
+    ];
     license = licenses.gpl2Only;
     platforms = [ "x86_64-linux" ];
   };
