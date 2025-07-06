From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php8{3,4}Extensions.oci8: 3.3.0 -> 3.4.0
Date: Sun, 06 Jul 2025 18:45:55 +0000
Message-ID: <422995.patch.8d702e9cfad3@nixpkgs.nixlore.dev>
In-Reply-To: <422995@nixpkgs.nixlore.dev>
References: <422995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422995/commits/8d702e9cfad35da2c0da0c2d3679714c47e49fe4
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/oci8/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/oci8/default.nix b/pkgs/development/php-packages/oci8/default.nix
index 7362fe517158..13e37275066a 100644
--- a/pkgs/development/php-packages/oci8/default.nix
+++ b/pkgs/development/php-packages/oci8/default.nix
@@ -19,8 +19,8 @@ let
       }
     else
       {
-        version = "3.3.0";
-        sha256 = "sha256-0y5VnRKspJYE6xWeBcX2OG2pJTNbB+27GMywDv4gzwQ=";
+        version = "3.4.0";
+        sha256 = "sha256-YPXDijyQxGHZbWHFEpx4xTq3hCJU3ANVIi5t0OqMEag=";
       };
 in
 buildPecl {
