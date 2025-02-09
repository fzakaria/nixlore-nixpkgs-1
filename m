From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clatd: 1.6 -> 2.0.0
Date: Sun, 09 Feb 2025 12:47:23 +0000
Message-ID: <380624.patch.8ed73031b2e9@nixpkgs.nixlore.dev>
In-Reply-To: <380624@nixpkgs.nixlore.dev>
References: <380624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380624/commits/8ed73031b2e9d1cab8367dc1ba139f1ce6e0a3fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clatd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clatd/package.nix b/pkgs/by-name/cl/clatd/package.nix
index fc5e9a792cee..73c4687cafdd 100644
--- a/pkgs/by-name/cl/clatd/package.nix
+++ b/pkgs/by-name/cl/clatd/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "clatd";
-  version = "1.6";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "toreanderson";
     repo = "clatd";
     rev = "v${version}";
-    hash = "sha256-ZUGWQTXXgATy539NQxkZSvQA7HIWkIPsw1NJrz0xKEg=";
+    hash = "sha256-+Zr/z9iTSceqfgZ676mH+lQ1I5JHCdJuG53syPOixBA=";
   };
 
   strictDeps = true;
