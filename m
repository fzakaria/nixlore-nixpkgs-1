From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] rPackages.rJava: fix build
Date: Sat, 26 Apr 2025 20:18:10 +0000
Message-ID: <402118.patch.40835aec4e27@nixpkgs.nixlore.dev>
In-Reply-To: <402118@nixpkgs.nixlore.dev>
References: <402118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402118/commits/40835aec4e2772e02d16f52b8844330d9bea89ca
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 07f6d034f795..ec73ca5602a5 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -697,6 +697,7 @@ let
       bzip2.dev
       icu
       xz.dev
+      zstd.dev
       pcre.dev
       jdk
       libzip
