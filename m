From: "Yo'av Moshe" <nixpkgs@yoavmoshe.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clapboard: add new maintainer
Date: Fri, 10 Jan 2025 20:17:59 +0000
Message-ID: <372739.patch.1281d304fd6c@nixpkgs.nixlore.dev>
In-Reply-To: <372739@nixpkgs.nixlore.dev>
References: <372739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372739/commits/1281d304fd6c8c1c46898623471c699dc3154fba
X-GitHub-Login: bjesus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clapboard/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/clapboard/package.nix b/pkgs/by-name/cl/clapboard/package.nix
index b9865237e6b9..5523b7b2439f 100644
--- a/pkgs/by-name/cl/clapboard/package.nix
+++ b/pkgs/by-name/cl/clapboard/package.nix
@@ -21,7 +21,10 @@ rustPlatform.buildRustPackage rec {
     description = "Wayland clipboard manager that will make you clap";
     homepage = "https://github.com/bjesus/clapboard";
     license = licenses.mit;
-    maintainers = with maintainers; [ dit7ya ];
+    maintainers = with maintainers; [
+      dit7ya
+      bjesus
+    ];
     platforms = platforms.linux;
     mainProgram = "clapboard";
   };
