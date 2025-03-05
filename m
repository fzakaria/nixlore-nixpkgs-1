From: "David Flatz" <david@upcs.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whitesur-cursors: 0-unstable-2022-06-17 -> 0-unstable-2025-01-13
Date: Wed, 05 Mar 2025 14:28:47 +0000
Message-ID: <387310.patch.c5a7c8b47373@nixpkgs.nixlore.dev>
In-Reply-To: <387310@nixpkgs.nixlore.dev>
References: <387310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387310/commits/c5a7c8b47373ed338b4b0f64cf7c690d1747a1df
X-GitHub-Login: freshprince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whitesur-cursors/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wh/whitesur-cursors/package.nix b/pkgs/by-name/wh/whitesur-cursors/package.nix
index a6d522dadee3..1eb142333195 100644
--- a/pkgs/by-name/wh/whitesur-cursors/package.nix
+++ b/pkgs/by-name/wh/whitesur-cursors/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "whitesur-cursors";
-  version = "0-unstable-2022-06-17";
+  version = "0-unstable-2025-01-13";
 
   src = fetchFromGitHub {
     owner = "vinceliuice";
     repo = "WhiteSur-cursors";
-    rev = "5c94e8c22de067282f4cf6d782afd7b75cdd08c8";
-    hash = "sha256-CFse0XZzJu+PWDcqmvIXvue+3cKX47oavZU9HYRDAg0=";
+    rev = "c8759f13de18612051e7c1250946f54e49128b61";
+    hash = "sha256-xzqX/Xa+SEJ6t5T6LMe4m0RBcwioX2B/DHUa6kigzm4=";
   };
 
   installPhase = ''
