From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] wayidle: remove tomfitzhenry as maintainer
Date: Thu, 15 May 2025 13:31:37 +0000
Message-ID: <407356.patch.97082c5ff9de@nixpkgs.nixlore.dev>
In-Reply-To: <407356@nixpkgs.nixlore.dev>
References: <407356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407356/commits/97082c5ff9de8376a87c9bf3c6b57d790f2f9cb9
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayidle/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/wayidle/package.nix b/pkgs/by-name/wa/wayidle/package.nix
index 8a0dae1133e4..6e3b7cdae297 100644
--- a/pkgs/by-name/wa/wayidle/package.nix
+++ b/pkgs/by-name/wa/wayidle/package.nix
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage rec {
     description = "Execute a program when a Wayland compositor reports being N seconds idle";
     homepage = "https://git.sr.ht/~whynothugo/wayidle";
     license = licenses.isc;
-    maintainers = with maintainers; [ tomfitzhenry ];
+    maintainers = [ ];
     mainProgram = "wayidle";
     platforms = platforms.linux;
   };
