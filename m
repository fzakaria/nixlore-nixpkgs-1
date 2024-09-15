From: "shenleban tongying" <shenlebantongying@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goldendict-ng: 24.05.05 -> 24.09.0
Date: Sun, 15 Sep 2024 14:46:19 +0000
Message-ID: <342086.patch.e11598efb908@nixpkgs.nixlore.dev>
In-Reply-To: <342086@nixpkgs.nixlore.dev>
References: <342086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342086/commits/e11598efb90882e8a7d5ce3a510eb016cd1c62c0
X-GitHub-Login: shenlebantongying
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/goldendict-ng/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/goldendict-ng/default.nix b/pkgs/applications/misc/goldendict-ng/default.nix
index 344f3439ef80..4d7c70e8bddb 100644
--- a/pkgs/applications/misc/goldendict-ng/default.nix
+++ b/pkgs/applications/misc/goldendict-ng/default.nix
@@ -30,13 +30,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "goldendict-ng";
-  version = "24.05.05";
+  version = "24.09.0";
 
   src = fetchFromGitHub {
     owner = "xiaoyifang";
     repo = "goldendict-ng";
-    rev = "v${finalAttrs.version}-LiXia.ecd1138c";
-    hash = "sha256-C/0FUFLE3R+tZyCL88BiSFOHPTanILD/fIIQ/OQBSfk=";
+    rev = "v${finalAttrs.version}-Release.316ec900";
+    hash = "sha256-LriKJLjqEuD0v8yjoE35O+V6oUX2jhWGFguqlXaDlQA=";
   };
 
   nativeBuildInputs = [ pkg-config cmake wrapQtAppsHook wrapGAppsHook3 ];
@@ -47,7 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     qtwebengine
     qt5compat
     qtmultimedia
-    qtspeech
     qtwayland
     libvorbis
     tomlplusplus
