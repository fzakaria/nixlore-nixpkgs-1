From: "nikolaizombie1" <fabio.matos999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waytrogen: 0.6.3 -> 0.6.6
Date: Mon, 03 Feb 2025 21:20:11 +0000
Message-ID: <379185.patch.1c4b2deb9f55@nixpkgs.nixlore.dev>
In-Reply-To: <379185@nixpkgs.nixlore.dev>
References: <379185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379185/commits/1c4b2deb9f55dd36038b0530374d4c7d2e673069
X-GitHub-Login: nikolaizombie1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waytrogen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/waytrogen/package.nix b/pkgs/by-name/wa/waytrogen/package.nix
index 036633da5da2..90c19a71ea84 100644
--- a/pkgs/by-name/wa/waytrogen/package.nix
+++ b/pkgs/by-name/wa/waytrogen/package.nix
@@ -10,13 +10,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "waytrogen";
-  version = "0.6.3";
+  version = "0.6.6";
 
   src = fetchFromGitHub {
     owner = "nikolaizombie1";
     repo = "waytrogen";
     tag = version;
-    hash = "sha256-jkrvtwkzlsQgbw8/N4uzeqQ3fVSur2oa21IOXRRgh9I=";
+    hash = "sha256-6wvuIeIp/BDo2ws1CWpSfDUhoBeiKGYQHjkIVDfkTjk=";
   };
 
   useFetchCargoVendor = true;
