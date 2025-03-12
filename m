From: "Nindouja" <nindouja@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] managarr: add darkalex and nindouja to maintainers
Date: Wed, 12 Mar 2025 22:56:02 +0000
Message-ID: <389382.patch.cf1dc580d1ef@nixpkgs.nixlore.dev>
In-Reply-To: <389382@nixpkgs.nixlore.dev>
References: <389382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389382/commits/cf1dc580d1ef0d884482e3032eb58d8e07b97043
X-GitHub-Login: Nindouja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/managarr/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/managarr/package.nix b/pkgs/by-name/ma/managarr/package.nix
index e90f4aa1c34e..32c11e7a7f54 100644
--- a/pkgs/by-name/ma/managarr/package.nix
+++ b/pkgs/by-name/ma/managarr/package.nix
@@ -25,7 +25,11 @@ rustPlatform.buildRustPackage rec {
     description = "TUI and CLI to manage your Servarrs";
     homepage = "https://github.com/Dark-Alex-17/managarr";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.IncredibleLaser ];
+    maintainers = [
+      lib.maintainers.IncredibleLaser
+      lib.maintainers.darkalex
+      lib.maintainers.nindouja
+    ];
     mainProgram = "managarr";
   };
 }
