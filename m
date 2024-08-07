From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] polonium: add HeitorAugustoLN as maintainer
Date: Wed, 07 Aug 2024 18:07:21 +0000
Message-ID: <333050.patch.b9f50da19cd4@nixpkgs.nixlore.dev>
In-Reply-To: <333050@nixpkgs.nixlore.dev>
References: <333050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333050/commits/b9f50da19cd453fc35016ba3ce4a40ded62bdaf4
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/3rdparty/addons/polonium.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/plasma-5/3rdparty/addons/polonium.nix b/pkgs/desktops/plasma-5/3rdparty/addons/polonium.nix
index 60638800fc90..6b924cd92287 100644
--- a/pkgs/desktops/plasma-5/3rdparty/addons/polonium.nix
+++ b/pkgs/desktops/plasma-5/3rdparty/addons/polonium.nix
@@ -45,7 +45,11 @@ buildNpmPackage rec {
   meta = with lib; {
     description = "Auto-tiler that uses KWin 6.0+ tiling functionality";
     license = licenses.mit;
-    maintainers = with maintainers; [ peterhoeg kotatsuyaki ];
+    maintainers = with maintainers; [
+      peterhoeg
+      kotatsuyaki
+      HeitorAugustoLN
+    ];
     inherit (plasma-framework.meta) platforms;
   };
 }
