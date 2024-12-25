From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sil-padauk: 5.001 -> 5.100
Date: Wed, 25 Dec 2024 00:53:53 +0000
Message-ID: <368037.patch.1b31020925da@nixpkgs.nixlore.dev>
In-Reply-To: <368037@nixpkgs.nixlore.dev>
References: <368037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368037/commits/1b31020925da44ba144d78bef648d18e7400e286
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sil-padauk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/sil-padauk/package.nix b/pkgs/by-name/si/sil-padauk/package.nix
index 911d5c937072..71a439856068 100644
--- a/pkgs/by-name/si/sil-padauk/package.nix
+++ b/pkgs/by-name/si/sil-padauk/package.nix
@@ -6,11 +6,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "sil-padauk";
-  version = "5.001";
+  version = "5.100";
 
   src = fetchzip {
     url = "https://software.sil.org/downloads/r/padauk/Padauk-${version}.zip";
-    hash = "sha256-rLzuDUd+idjTN0xQxblXQ9V2rQtJPN2EtWGmTRY1R7U=";
+    hash = "sha256-Y4ZcxbPcgF349wDuT352xqaJji+FMfBH6P7WSWOw2iI=";
   };
 
   installPhase = ''
