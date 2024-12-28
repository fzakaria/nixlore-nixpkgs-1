From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.qt-jdenticon: 0.3.0 -> 0.3.1
Date: Sat, 28 Dec 2024 00:53:48 +0000
Message-ID: <368687.patch.0a75a0a41633@nixpkgs.nixlore.dev>
In-Reply-To: <368687@nixpkgs.nixlore.dev>
References: <368687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368687/commits/0a75a0a416336c4cf1fb0549a11e9ca089139214
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-jdenticon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-jdenticon/default.nix b/pkgs/development/libraries/qt-jdenticon/default.nix
index 1eec74a154ff..9c746fe7550b 100644
--- a/pkgs/development/libraries/qt-jdenticon/default.nix
+++ b/pkgs/development/libraries/qt-jdenticon/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qt-jdenticon";
-  version = "0.3.0";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "Nheko-Reborn";
     repo = "qt-jdenticon";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Q5M7+XkY+/IS45rcFLYPfbcvQm8LDk4S9gzKigCIM7s=";
+    hash = "sha256-3XJHBn+S6oDPfmWSyFDW7qkg69wuxj+GUqMBUCDp3n0=";
   };
 
   nativeBuildInputs = [ qmake ];
