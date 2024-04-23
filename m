From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/71] obs-studio-plugins.advanced-scene-switcher: CUDA fixups
Date: Tue, 23 Apr 2024 03:54:48 +0000
Message-ID: <306172.patch.da21148102b7@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/da21148102b71c1d185a28d2e5aba3166586df04
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../obs-studio/plugins/advanced-scene-switcher/default.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix b/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix
index 68d48e71d1c7..03b7931bf8d4 100644
--- a/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     libremidi
     nlohmann_json
     obs-studio
-    opencv
+    (lib.getOutput "cxxdev" opencv)
     procps
     qtbase
     tesseract
