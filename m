From: "osbm" <osmanfbayram@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.manim-slides: remove dependency
Date: Tue, 18 Mar 2025 17:42:29 +0000
Message-ID: <391025.patch.21840efad387@nixpkgs.nixlore.dev>
In-Reply-To: <391025@nixpkgs.nixlore.dev>
References: <391025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391025/commits/21840efad387b8dbd1bd63d6a11e9ac84a52676a
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/manim-slides/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/manim-slides/default.nix b/pkgs/development/python-modules/manim-slides/default.nix
index fba53e41110f..d2c197a92e47 100644
--- a/pkgs/development/python-modules/manim-slides/default.nix
+++ b/pkgs/development/python-modules/manim-slides/default.nix
@@ -9,7 +9,6 @@
   manim,
   ffmpeg,
 
-  av,
   beautifulsoup4,
   click,
   click-default-group,
@@ -59,7 +58,6 @@ buildPythonPackage rec {
 
   dependencies =
     [
-      av
       beautifulsoup4
       click
       click-default-group
