From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thc-hydra: upgrade pcre to pcre2
Date: Mon, 21 Apr 2025 06:45:05 +0000
Message-ID: <400476.patch.c3831631816e@nixpkgs.nixlore.dev>
In-Reply-To: <400476@nixpkgs.nixlore.dev>
References: <400476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400476/commits/c3831631816e94af09a17b17ebbd32bdd4e6e23a
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream upgraded at version 9.4
---
 pkgs/by-name/th/thc-hydra/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/thc-hydra/package.nix b/pkgs/by-name/th/thc-hydra/package.nix
index f65c0428f7c5..5d974aa26ddf 100644
--- a/pkgs/by-name/th/thc-hydra/package.nix
+++ b/pkgs/by-name/th/thc-hydra/package.nix
@@ -6,7 +6,7 @@
   openssl,
   ncurses,
   libidn,
-  pcre,
+  pcre2,
   libssh,
   libmysqlclient,
   libpq,
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
     openssl
     ncurses
     libidn
-    pcre
+    pcre2
     libssh
     libmysqlclient
     libpq
