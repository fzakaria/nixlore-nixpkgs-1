From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.asciicast: fix build
Date: Fri, 23 May 2025 08:43:04 +0000
Message-ID: <410081.patch.f76b16a6a5f7@nixpkgs.nixlore.dev>
In-Reply-To: <410081@nixpkgs.nixlore.dev>
References: <410081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410081/commits/f76b16a6a5f70fc95c5c3b8bd895637d83f92284
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 14895b28cd5a..60d1d66b2fc8 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -997,11 +997,12 @@ let
       libpq
     ];
     asciicast = with pkgs; [
-      xz.dev
       bzip2.dev
-      zlib.dev
       icu.dev
       libdeflate
+      xz.dev
+      zlib.dev
+      zstd.dev
     ];
     island = [ pkgs.gsl.dev ];
     knowYourCG = with pkgs; [
