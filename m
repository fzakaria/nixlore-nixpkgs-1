From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] traderepublic-portfolio-downloader: 0.18.0 -> 0.19.0
Date: Fri, 18 Apr 2025 18:57:19 +0000
Message-ID: <399822.patch.25d27fcffb96@nixpkgs.nixlore.dev>
In-Reply-To: <399822@nixpkgs.nixlore.dev>
References: <399822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399822/commits/25d27fcffb9647b9f37285392d7a2b15a56673f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tr/traderepublic-portfolio-downloader/package.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/traderepublic-portfolio-downloader/package.nix b/pkgs/by-name/tr/traderepublic-portfolio-downloader/package.nix
index 414b1d0e8c05..44349b36d388 100644
--- a/pkgs/by-name/tr/traderepublic-portfolio-downloader/package.nix
+++ b/pkgs/by-name/tr/traderepublic-portfolio-downloader/package.nix
@@ -5,16 +5,16 @@
 }:
 buildGoModule rec {
   pname = "traderepublic-portfolio-downloader";
-  version = "0.18.0";
+  version = "0.19.0";
 
   src = fetchFromGitHub {
     owner = "dhojayev";
     repo = "traderepublic-portfolio-downloader";
     tag = "v${version}";
-    hash = "sha256-U3cyQ449e7whFE5DnOlYL6qdOQgkpLPnd5ZxAG+WkRc=";
+    hash = "sha256-z+8VIN3rN1s8VFIGIJ6mwKbcajIcfN0TnB0Vfq5VXYM=";
   };
 
-  vendorHash = "sha256-VzBBY1mNbT6qHnsy1GE+jWXHZcUo3TNefQixVFF+HYA=";
+  vendorHash = "sha256-MapulF+ppRW3ClI9RlVV5TEp/nNQz3LD5WdwN5AL8sw=";
 
   postInstall = ''
     mv $out/bin/public $out/bin/traderepublic-portfolio-downloader
