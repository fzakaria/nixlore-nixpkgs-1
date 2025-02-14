From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprprop: 0.1-unstable-2025-01-29 -> 0.1-unstable-2025-02-13
Date: Fri, 14 Feb 2025 08:55:55 +0000
Message-ID: <381986.patch.2a46ccca6815@nixpkgs.nixlore.dev>
In-Reply-To: <381986@nixpkgs.nixlore.dev>
References: <381986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381986/commits/2a46ccca6815efc9b7c87bc3918a18a89af557ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprprop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyprprop/package.nix b/pkgs/by-name/hy/hyprprop/package.nix
index a4f2c5dc0ede..8c9bee6d7e72 100644
--- a/pkgs/by-name/hy/hyprprop/package.nix
+++ b/pkgs/by-name/hy/hyprprop/package.nix
@@ -14,13 +14,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "hyprprop";
-  version = "0.1-unstable-2025-01-29";
+  version = "0.1-unstable-2025-02-13";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "contrib";
-    rev = "d449f6e1fc31084437ebc0c45057ee656f593efd";
-    hash = "sha256-8ytokHHcKusbspRaiGP38s7fHU105JRvO9GRTzcRklg=";
+    rev = "59178a657b7e09ddf82b9e79681f482b6c2f378b";
+    hash = "sha256-kXdVW89VJoG+W6N1u0m8hgK2VIWUAweQVzehRZwdNSo=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/hyprprop";
