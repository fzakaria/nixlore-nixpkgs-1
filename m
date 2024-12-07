From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] sequin: 0.2.0 -> 0.3.0
Date: Sat, 07 Dec 2024 23:47:06 +0000
Message-ID: <362977.patch.6e7c5c24a41d@nixpkgs.nixlore.dev>
In-Reply-To: <362977@nixpkgs.nixlore.dev>
References: <362977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362977/commits/6e7c5c24a41d123582b95a938d0b275f2021cc0c
X-GitHub-Login: nikolaizombie1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sequin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/sequin/package.nix b/pkgs/by-name/se/sequin/package.nix
index aa549c87b63b..d6a5c4bdda85 100644
--- a/pkgs/by-name/se/sequin/package.nix
+++ b/pkgs/by-name/se/sequin/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "sequin";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "charmbracelet";
     repo = "sequin";
     rev = "refs/tags/v${version}";
-    hash = "sha256-uXfpsrjkJ/qdzoaJXY4vJJPEgcnH7wwFvfHskmEK5VA=";
+    hash = "sha256-pGZ7QmmPIpXrRcfkbEbTZzHXHtqPwU8Cju9Q2xtSqvw=";
   };
 
-  vendorHash = "sha256-gdFmvLnf5xW7MKOlRueeoLDTCs7LgMtKiVHS0PAwomc=";
+  vendorHash = "sha256-LehOqSahbF3Nqm0/bJ0Q3mR0ds8FEXaLEvGLwzPdvU4=";
 
   ldflags = [
     "-X main.Version=${version}"
