From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php8{1-4}Extensions.mailparse: 3.1.6 -> 3.1.8
Date: Sun, 26 Jan 2025 21:23:19 +0000
Message-ID: <377127.patch.8a2ba6ebb446@nixpkgs.nixlore.dev>
In-Reply-To: <377127@nixpkgs.nixlore.dev>
References: <377127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377127/commits/8a2ba6ebb44622856bfef53dc4e670bb653a3910
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/mailparse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/mailparse/default.nix b/pkgs/development/php-packages/mailparse/default.nix
index e0dba768aa80..a6f914294e56 100644
--- a/pkgs/development/php-packages/mailparse/default.nix
+++ b/pkgs/development/php-packages/mailparse/default.nix
@@ -7,8 +7,8 @@
 buildPecl {
   pname = "mailparse";
 
-  version = "3.1.6";
-  hash = "sha256-pp8WBVg+q9tZws1MFzNLMmc5ih1H4f1+25LYvvne4Ag=";
+  version = "3.1.8";
+  hash = "sha256-Wb6rTvhRdwxJW6egcmq0DgmBNUaaEdnI5mWwiclu/C8=";
 
   internalDeps = [ php.extensions.mbstring ];
   postConfigure = ''
