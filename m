From: "Cryolitia PukNgae" <Cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] source-han-serif: 2.001 -> 2.003, source-han-serif-vf-{otf,ttf]: 2.002 -> 2.003
Date: Sat, 14 Dec 2024 07:47:07 +0000
Message-ID: <365130.patch.61f89dbd2de3@nixpkgs.nixlore.dev>
In-Reply-To: <365130@nixpkgs.nixlore.dev>
References: <365130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365130/commits/61f89dbd2de318bbc0ece6daed623d9b46580d8a
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/source-han/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/data/fonts/source-han/default.nix b/pkgs/data/fonts/source-han/default.nix
index a9bed1b2a12f..77489597a876 100644
--- a/pkgs/data/fonts/source-han/default.nix
+++ b/pkgs/data/fonts/source-han/default.nix
@@ -97,8 +97,8 @@ in
   serif = makeSuperOTC {
     family = "serif";
     description = "serif";
-    rev = "2.001R";
-    hash = "sha256-ULdrtPLtzsgfZEHWkr4ebC/FSROHBWJJVD+PzdIJ6Og=";
+    rev = "2.003R";
+    hash = "sha256-buaJq1eJSuNa9gSnPpXDcr2gMGYQ/6F5pHCOjNR6eV8=";
     zip = ".zip";
     prefix = "01_";
   };
@@ -126,15 +126,15 @@ in
 
   serif-vf-otf = makeVariable {
     family = "serif";
-    version = "2.002";
-    hash = "sha256-8sD4bU6w7HBm4vBuPAjcjpxN2rtEJugAw+X0bAOcmjA=";
+    version = "2.003";
+    hash = "sha256-a6295Ukha9QY5ByMr2FUy13j5gZ1itnezvfJWmJjqt0=";
     format = "otf";
   };
 
   serif-vf-ttf = makeVariable {
     family = "serif";
-    version = "2.002";
-    hash = "sha256-dmTZFRsD55WCOg2+sqd8bkmTSnSNn5xUYf0PgzIvzww=";
+    version = "2.003";
+    hash = "sha256-F+FUQunfyAEBVV10lZxC3dzGTWhHgHzpTO8CjC3n4WY=";
     format = "ttf";
   };
 }
