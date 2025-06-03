From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unityhub: add missing dependencies for bug reporter
Date: Tue, 03 Jun 2025 11:48:37 +0000
Message-ID: <413565.patch.b6fd30e3a270@nixpkgs.nixlore.dev>
In-Reply-To: <413565@nixpkgs.nixlore.dev>
References: <413565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413565/commits/b6fd30e3a270399ae22db8bdd2f5f4a305b2e0f5
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/unityhub/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/unityhub/default.nix b/pkgs/development/tools/unityhub/default.nix
index f9ab105fdd72..9d4dd766f390 100644
--- a/pkgs/development/tools/unityhub/default.nix
+++ b/pkgs/development/tools/unityhub/default.nix
@@ -110,6 +110,10 @@ stdenv.mkDerivation rec {
         # Unity Editor 6000 specific dependencies
         harfbuzz
         vulkan-loader
+
+        # Unity Bug Reporter specific dependencies
+        xorg.libICE
+        xorg.libSM
       ]
       ++ extraLibs pkgs;
   };
