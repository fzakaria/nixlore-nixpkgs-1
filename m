From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tomb: 2.10 -> 2.11
Date: Sat, 13 Jul 2024 11:18:12 +0000
Message-ID: <326794.patch.a78b3c85be57@nixpkgs.nixlore.dev>
In-Reply-To: <326794@nixpkgs.nixlore.dev>
References: <326794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326794/commits/a78b3c85be57795c5e2c0191536b1213e8556176
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dyne/tomb/compare/v2.10...v2.11
https://github.com/dyne/tomb/blob/v2.11/ChangeLog.md#211
---
 pkgs/os-specific/linux/tomb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/tomb/default.nix b/pkgs/os-specific/linux/tomb/default.nix
index 98dd9bc1dbca..d2465cbade74 100644
--- a/pkgs/os-specific/linux/tomb/default.nix
+++ b/pkgs/os-specific/linux/tomb/default.nix
@@ -22,13 +22,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "tomb";
-  version = "2.10";
+  version = "2.11";
 
   src = fetchFromGitHub {
     owner = "dyne";
     repo = "Tomb";
     rev = "refs/tags/v${version}";
-    hash = "sha256-lLxQJX0P6b6lbXEcrq45EsX9iKiayZ9XkhqgMfpN3/w=";
+    hash = "sha256-H9etbodTKxROJAITbViQQ6tkEr9rKNITTHfsGGQbyR0=";
   };
 
   buildInputs = [ zsh pinentry ];
