From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpack: allow building on all platforms
Date: Sat, 19 Apr 2025 15:45:07 +0000
Message-ID: <400100.patch.441df5805605@nixpkgs.nixlore.dev>
In-Reply-To: <400100@nixpkgs.nixlore.dev>
References: <400100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400100/commits/441df5805605d651e1b727d3cb71630a22f1c058
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpack/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpack/package.nix b/pkgs/by-name/mp/mpack/package.nix
index 5fc18538ed0c..567fb303f7ce 100644
--- a/pkgs/by-name/mp/mpack/package.nix
+++ b/pkgs/by-name/mp/mpack/package.nix
@@ -94,7 +94,6 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Utilities for encoding and decoding binary files in MIME";
     license = licenses.free;
-    platforms = platforms.linux;
     maintainers = with maintainers; [ tomodachi94 ];
   };
 }
