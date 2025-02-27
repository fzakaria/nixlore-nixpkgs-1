From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentofu-ls: 0-unstable-2025-01-01 -> 0-unstable-2025-02-26
Date: Thu, 27 Feb 2025 11:39:08 +0000
Message-ID: <385530.patch.ee9e6fa97d6e@nixpkgs.nixlore.dev>
In-Reply-To: <385530@nixpkgs.nixlore.dev>
References: <385530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385530/commits/ee9e6fa97d6e54fc524eaab6273279efae448027
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentofu-ls/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opentofu-ls/package.nix b/pkgs/by-name/op/opentofu-ls/package.nix
index 37d5e220f2a6..2dc4704d2302 100644
--- a/pkgs/by-name/op/opentofu-ls/package.nix
+++ b/pkgs/by-name/op/opentofu-ls/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule {
   pname = "opentofu-ls";
-  version = "0-unstable-2025-01-01";
+  version = "0-unstable-2025-02-26";
 
   src = fetchFromGitHub {
     owner = "opentofu";
     repo = "opentofu-ls";
-    rev = "e6fe83c83107728dd39bb9324b8e1ecc31ad44d3";
-    hash = "sha256-3d/vlW+U1YrGR34edyaMZmV6HaMra0yDCgnQwkQGzuY=";
+    rev = "978a5fb56519a9f17833709119d2eb5fe604784e";
+    hash = "sha256-xBJkIuYqqUan2fo+s426vEIr5Qri8dM5arJACvKFjws=";
   };
 
   vendorHash = "sha256-CrbLqcwPXHB80m4VhqrC8j5VhU2BUeuNy87+bc+Bq6I=";
