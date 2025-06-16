From: "Flawake" <60014996+Flawake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unityhub: add missing dependencies for font rendering
Date: Mon, 16 Jun 2025 15:11:46 +0000
Message-ID: <417264.patch.c278dfd3e770@nixpkgs.nixlore.dev>
In-Reply-To: <417264@nixpkgs.nixlore.dev>
References: <417264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417264/commits/c278dfd3e770e97bc5448be9dd253cff9c3455cf
X-GitHub-Login: Flawake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/unityhub/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/unityhub/default.nix b/pkgs/development/tools/unityhub/default.nix
index 9d4dd766f390..2c624dc3f848 100644
--- a/pkgs/development/tools/unityhub/default.nix
+++ b/pkgs/development/tools/unityhub/default.nix
@@ -114,6 +114,11 @@ stdenv.mkDerivation rec {
         # Unity Bug Reporter specific dependencies
         xorg.libICE
         xorg.libSM
+
+        # Fonts used by built-in and third party editor tools
+        corefonts
+        dejavu_fonts
+        liberation_ttf
       ]
       ++ extraLibs pkgs;
   };
