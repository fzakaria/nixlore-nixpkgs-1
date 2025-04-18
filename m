From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steel: 0.6.0-unstable-2025-04-08 -> 0.6.0-unstable-2025-04-17
Date: Fri, 18 Apr 2025 17:37:32 +0000
Message-ID: <399804.patch.0c038cf5914a@nixpkgs.nixlore.dev>
In-Reply-To: <399804@nixpkgs.nixlore.dev>
References: <399804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399804/commits/0c038cf5914aa832c723cc05260c49f4e8a3a9e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/steel/package.nix b/pkgs/by-name/st/steel/package.nix
index 7f4d88d8e562..2fe3359669a1 100644
--- a/pkgs/by-name/st/steel/package.nix
+++ b/pkgs/by-name/st/steel/package.nix
@@ -20,13 +20,13 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "steel";
-  version = "0.6.0-unstable-2025-04-08";
+  version = "0.6.0-unstable-2025-04-17";
 
   src = fetchFromGitHub {
     owner = "mattwparas";
     repo = "steel";
-    rev = "764cc318dd427f7502f0c7f2a3bb9f1ba4705cd7";
-    hash = "sha256-Uxqy8vzRgQ3B/aAUV04OQumWrD9l4RNx1BX20R6lfAE=";
+    rev = "2f28ab10523198726d343257d29d892864e897b0";
+    hash = "sha256-GcbuuaevPK5EOh0/IVgoL2MPC9ukDc8VXkdgbPX4quE=";
   };
 
   useFetchCargoVendor = true;
