From: "Charlie Root" <charlie@charlieroot.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rmpc: add bloxx12 to maintainers
Date: Fri, 01 Nov 2024 20:27:00 +0000
Message-ID: <352977.patch.e48c3685b026@nixpkgs.nixlore.dev>
In-Reply-To: <352977@nixpkgs.nixlore.dev>
References: <352977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352977/commits/e48c3685b026ea1a9f20fecaceb20a87df1c92e1
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmpc/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rm/rmpc/package.nix b/pkgs/by-name/rm/rmpc/package.nix
index 9df67d7d44a8..ed25639833e2 100644
--- a/pkgs/by-name/rm/rmpc/package.nix
+++ b/pkgs/by-name/rm/rmpc/package.nix
@@ -48,7 +48,10 @@ rustPlatform.buildRustPackage rec {
       album art through kitty image protocol without any ugly hacks. It also features ranger/lf
       inspired browsing of songs and other goodies.
     '';
-    maintainers = with lib.maintainers; [ donovanglover ];
+    maintainers = with lib.maintainers; [
+      donovanglover
+      bloxx12
+    ];
     mainProgram = "rmpc";
     platforms = lib.platforms.linux;
   };
