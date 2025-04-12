From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ettercap: upgrade pcre to pcre2
Date: Sat, 12 Apr 2025 07:54:47 +0000
Message-ID: <398081.patch.327a23515dc9@nixpkgs.nixlore.dev>
In-Reply-To: <398081@nixpkgs.nixlore.dev>
References: <398081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398081/commits/327a23515dc93d9fbc4b6042b88dd566304bc098
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to: https://github.com/NixOS/nixpkgs/issues/356387. pcre2 support for ettercap is implemented in this PR: https://github.com/Ettercap/ettercap/pull/1170
---
 pkgs/by-name/et/ettercap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/et/ettercap/package.nix b/pkgs/by-name/et/ettercap/package.nix
index 29d558b35896..8bd47cd8f085 100644
--- a/pkgs/by-name/et/ettercap/package.nix
+++ b/pkgs/by-name/et/ettercap/package.nix
@@ -8,7 +8,7 @@
   libnet,
   zlib,
   curl,
-  pcre,
+  pcre2,
   openssl,
   ncurses,
   glib,
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
     libnet
     zlib
     curl
-    pcre
+    pcre2
     openssl
     ncurses
     glib
