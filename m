From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fluent-bit: 2.2.2 -> 2.2.3
Date: Thu, 23 May 2024 13:56:01 +0000
Message-ID: <313994.patch.2d0c3a1e1fc0@nixpkgs.nixlore.dev>
In-Reply-To: <313994@nixpkgs.nixlore.dev>
References: <313994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313994/commits/2d0c3a1e1fc0cb157a00bca3c138b94289db2c57
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://fluentbit.io/blog/2024/05/21/statement-on-cve-2024-4323-and-its-fix/
---
 pkgs/tools/misc/fluent-bit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/fluent-bit/default.nix b/pkgs/tools/misc/fluent-bit/default.nix
index b5b24e3faee3..653769b984b2 100644
--- a/pkgs/tools/misc/fluent-bit/default.nix
+++ b/pkgs/tools/misc/fluent-bit/default.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fluent-bit";
-  version = "2.2.2";
+  version = "2.2.3";
 
   src = fetchFromGitHub {
     owner = "fluent";
     repo = "fluent-bit";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-+AkIoGIAwz5dqQGtTJQjz+a9jgtxU1zwDuivj862Rw0=";
+    hash = "sha256-EeQFXuS8FR3vcvKGjxkiiehlvMuHHpvT4JU7bYptOnc=";
   };
 
   nativeBuildInputs = [ cmake flex bison ];
