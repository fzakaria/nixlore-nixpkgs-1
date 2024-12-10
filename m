From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librime-octagram: 0-unstable-2024-02-05 -> 0-unstable-2024-11-18
Date: Tue, 10 Dec 2024 05:34:27 +0000
Message-ID: <363830.patch.68327e14007c@nixpkgs.nixlore.dev>
In-Reply-To: <363830@nixpkgs.nixlore.dev>
References: <363830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363830/commits/68327e14007c1e1456d2f669e966652e1eb239e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librime-octagram/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librime-octagram/package.nix b/pkgs/by-name/li/librime-octagram/package.nix
index b1b96d5eea6c..fe6d0f30da8e 100644
--- a/pkgs/by-name/li/librime-octagram/package.nix
+++ b/pkgs/by-name/li/librime-octagram/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "librime-octagram";
-  version = "0-unstable-2024-02-05";
+  version = "0-unstable-2024-11-18";
 
   src = fetchFromGitHub {
     owner = "lotem";
     repo = "librime-octagram";
-    rev = "bd12863f45fbbd5c7db06d5ec8be8987b10253bf";
-    hash = "sha256-77g72tee4ahNcu3hfW1Okqr9z8Y6WrPgUhw316O72Ng=";
+    rev = "dfcc15115788c828d9dd7b4bff68067d3ce2ffb8";
+    hash = "sha256-dgUsH10V87mEcX/k3N118qbKo3fKDFcS8inhS6p5bJc=";
   };
 
   installPhase = ''
