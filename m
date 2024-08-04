From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] junest: 7.4.8 -> 7.4.9
Date: Sun, 04 Aug 2024 00:25:47 +0000
Message-ID: <332116.patch.311fada2d68a@nixpkgs.nixlore.dev>
In-Reply-To: <332116@nixpkgs.nixlore.dev>
References: <332116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332116/commits/311fada2d68a3f443d470ec6dafa002de9cd889d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/junest/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ju/junest/package.nix b/pkgs/by-name/ju/junest/package.nix
index a74a9815a81c..2890f345964b 100644
--- a/pkgs/by-name/ju/junest/package.nix
+++ b/pkgs/by-name/ju/junest/package.nix
@@ -2,13 +2,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "junest";
-  version = "7.4.8";
+  version = "7.4.9";
 
   src = fetchFromGitHub {
     owner = "fsquillace";
     repo = "junest";
     rev = "refs/tags/${version}";
-    hash = "sha256-9yrQ721fHUxXEZ0mh27SB8yoUH67ltOktUq3kr4qrBc=";
+    hash = "sha256-iPZN4zPHRsOh5GjRUbeEQj7BYO2Ng93mNn8TvxpDN3Q=";
   };
 
   dontBuild = true;
