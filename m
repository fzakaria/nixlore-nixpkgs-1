From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php8{1-4}Extensions.parallel: 1.2.4 -> 1.2.6
Date: Sat, 12 Apr 2025 09:02:45 +0000
Message-ID: <398095.patch.6b9ee4386f01@nixpkgs.nixlore.dev>
In-Reply-To: <398095@nixpkgs.nixlore.dev>
References: <398095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398095/commits/6b9ee4386f01e7ced3f87db38f2e39bbf1851127
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/parallel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/parallel/default.nix b/pkgs/development/php-packages/parallel/default.nix
index abb5da0bb888..c3ab601ae1d5 100644
--- a/pkgs/development/php-packages/parallel/default.nix
+++ b/pkgs/development/php-packages/parallel/default.nix
@@ -6,8 +6,8 @@
 
 buildPecl {
   pname = "parallel";
-  version = "1.2.4";
-  hash = "sha256-s9W9aZpQsJLdzZ/d2E1iGDsMTAAjeWbOgWeKP6nNp0A=";
+  version = "1.2.6";
+  hash = "sha256-tFQUbRxEb7gJlec0447akrngkJ0UZqojz5QNfXqvDcA=";
   meta = {
     description = "Parallel concurrency API";
     # parallel extension requires PHP with ZTS enabled
