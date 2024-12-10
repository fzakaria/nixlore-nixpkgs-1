From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sequin: 0.2.0 -> 0.3.0
Date: Tue, 10 Dec 2024 00:47:35 +0000
Message-ID: <363764.patch.ae2e62808944@nixpkgs.nixlore.dev>
In-Reply-To: <363764@nixpkgs.nixlore.dev>
References: <363764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363764/commits/ae2e62808944938830e40666c773af8b62d6e796
X-GitHub-Login: r-ryantm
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
