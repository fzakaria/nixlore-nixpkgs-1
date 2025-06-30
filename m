From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-protocols: 0-unstable-2025-06-19 -> 0-unstable-2025-06-24
Date: Mon, 30 Jun 2025 16:41:24 +0000
Message-ID: <421291.patch.b9d7717e141e@nixpkgs.nixlore.dev>
In-Reply-To: <421291@nixpkgs.nixlore.dev>
References: <421291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421291/commits/b9d7717e141ef188586b254148e00f6846ea8e1c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-protocols/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-protocols/package.nix b/pkgs/by-name/co/cosmic-protocols/package.nix
index 01db9b8bf909..ffe2b310cfb8 100644
--- a/pkgs/by-name/co/cosmic-protocols/package.nix
+++ b/pkgs/by-name/co/cosmic-protocols/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "cosmic-protocols";
-  version = "0-unstable-2025-06-19";
+  version = "0-unstable-2025-06-24";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-protocols";
-    rev = "408af98de5122577a0df80a64b85c7e1c5c7b6e0";
-    hash = "sha256-yfCtv0HfxlyCABCVTRUiutHxfPEu0Anp+cdkdVwyyRY=";
+    rev = "4f053317cc9a0e776bc24610df91ff84dfd6cc7b";
+    hash = "sha256-p4xRATocwG/QZtjI6fj1CPc+3jqlqr1mwoqojFxfpFE=";
   };
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
