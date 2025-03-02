From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustus: 1.1.2 -> 1.1.3
Date: Sun, 02 Mar 2025 22:29:11 +0000
Message-ID: <386493.patch.7185fed383e0@nixpkgs.nixlore.dev>
In-Reply-To: <386493@nixpkgs.nixlore.dev>
References: <386493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386493/commits/7185fed383e040ace416c0e4283afc0a6ca11457
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustus/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rustus/package.nix b/pkgs/by-name/ru/rustus/package.nix
index 01ede983f4d8..2d6e9126502c 100644
--- a/pkgs/by-name/ru/rustus/package.nix
+++ b/pkgs/by-name/ru/rustus/package.nix
@@ -12,7 +12,7 @@
 
 let
   pname = "rustus";
-  version = "1.1.2";
+  version = "1.1.3";
 in
 rustPlatform.buildRustPackage {
   inherit pname version;
@@ -21,11 +21,11 @@ rustPlatform.buildRustPackage {
     owner = "s3rius";
     repo = "rustus";
     tag = version;
-    hash = "sha256-GgivjhgM1jl6fCNO5tPjtQmQl/me8FxXskZ4laTnkVE=";
+    hash = "sha256-ALnb6ICg+TZRuHayhozwJ5+imabgjBYX4W42ydhkzv0=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-dDcdGTtwReplQgkvDjZKvQ71tdTvyXaF2vXWgOd6Eio=";
+  cargoHash = "sha256-df92+gp/DtdHwPxJF89zKHjmVWzfrjnD8wAlrPRyyxk=";
 
   env.OPENSSL_NO_VENDOR = 1;
 
