From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goat-cli: 1.1.0 -> 1.3.0
Date: Tue, 31 Dec 2024 21:36:13 +0000
Message-ID: <369789.patch.f3e513a12b0d@nixpkgs.nixlore.dev>
In-Reply-To: <369789@nixpkgs.nixlore.dev>
References: <369789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369789/commits/f3e513a12b0db228dba70254839ecbe72d317f47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goat-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goat-cli/package.nix b/pkgs/by-name/go/goat-cli/package.nix
index 3c64d184b4f2..36776314d6b7 100644
--- a/pkgs/by-name/go/goat-cli/package.nix
+++ b/pkgs/by-name/go/goat-cli/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "goat-cli";
-  version = "1.1.0";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     repo = "goat";
     owner = "studio-b12";
     rev = "v${version}";
-    hash = "sha256-H7ea3XOBfQ7bIX5SbxPd+fcSlMurSWXGXe+/LsqSc0A=";
+    hash = "sha256-g5iS0XCRv97uX45BMqyFNodjjZ3Q9OeMJXAdsPwLCEg=";
   };
 
-  vendorHash = "sha256-DtEXgGYSkWO876so6LEOkhVwDt/zrflDZdY4O2lz1mw=";
+  vendorHash = "sha256-MOsxM8CSjK5j/guEwRFWHZ4+gdAHa5txVXw67jzwyLQ=";
 
   ldflags = [
     "-s"
