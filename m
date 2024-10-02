From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csv-tui: 1.1 -> 1.2
Date: Wed, 02 Oct 2024 22:35:05 +0000
Message-ID: <346019.patch.c21506fb900a@nixpkgs.nixlore.dev>
In-Reply-To: <346019@nixpkgs.nixlore.dev>
References: <346019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346019/commits/c21506fb900a9a45cf835898671ebeea60e809c1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csv-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cs/csv-tui/package.nix b/pkgs/by-name/cs/csv-tui/package.nix
index cab49e4ddaa7..a56c08e4ec8f 100644
--- a/pkgs/by-name/cs/csv-tui/package.nix
+++ b/pkgs/by-name/cs/csv-tui/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "csv-tui";
-  version = "1.1";
+  version = "1.2";
 
   src = fetchFromGitHub {
     owner = "nathangavin";
     repo = "csv-tui";
     rev = "v${version}";
-    hash = "sha256-IRXLwZ2FHcCDmDVJ0xnV/4q+X2AFXPX/+Ph4Xxo3DyM=";
+    hash = "sha256-T8T9fW4E/wigktSomoc+xPkVqX5T3OnTmL4XIT5YXe8=";
   };
 
-  cargoHash = "sha256-wgeVcX0zSXffAuvKw2eKXC846WlC8F9UGMoxP3IXoLE=";
+  cargoHash = "sha256-WDUw539G15rf2X1NWLRCHIxMqyuxthEy8Cbn5XgIFCk=";
 
   meta = {
     description = "Terminal based csv editor which is designed to be memory efficient but still useful";
