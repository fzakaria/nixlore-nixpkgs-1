From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] signalbackup-tools: 20250513-1 -> 20250519
Date: Tue, 01 Jul 2025 09:28:25 +0000
Message-ID: <421438.patch.9037511a76e9@nixpkgs.nixlore.dev>
In-Reply-To: <421438@nixpkgs.nixlore.dev>
References: <421438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421438/commits/9037511a76e9e9a83f6cf65ca9814d05bb3158b2
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bepaald/signalbackup-tools/compare/20250513-1...20250519
(cherry picked from commit 4fe59caf7faeb3607a4e1fa557a3415167f86d7f)
---
 pkgs/by-name/si/signalbackup-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/signalbackup-tools/package.nix b/pkgs/by-name/si/signalbackup-tools/package.nix
index 763431473f29..02627f9e0241 100644
--- a/pkgs/by-name/si/signalbackup-tools/package.nix
+++ b/pkgs/by-name/si/signalbackup-tools/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "signalbackup-tools";
-  version = "20250513-1";
+  version = "20250519";
 
   src = fetchFromGitHub {
     owner = "bepaald";
     repo = "signalbackup-tools";
     rev = version;
-    hash = "sha256-JUMAA7B+2yJlkAd3JoJgEk8N73FzmbJFeMbrEx/BiVg=";
+    hash = "sha256-4h6eYP7Lvagm0GmkwtK1CNa/FaaWj0A78Ralevjmj5I=";
   };
 
   nativeBuildInputs =
