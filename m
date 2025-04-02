From: "Jan van Esdonk" <jan+dev@vanesdonk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bruno: 1.40.1 -> 2.0.1
Date: Wed, 02 Apr 2025 07:59:51 +0000
Message-ID: <395413.patch.afa74fd81bc3@nixpkgs.nixlore.dev>
In-Reply-To: <395413@nixpkgs.nixlore.dev>
References: <395413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395413/commits/afa74fd81bc3364db7b2def6de040ceb6afafa16
X-GitHub-Login: javaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/bruno/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
index e70249029444..213057d99a3e 100644
--- a/pkgs/by-name/br/bruno/package.nix
+++ b/pkgs/by-name/br/bruno/package.nix
@@ -17,20 +17,20 @@
 
 buildNpmPackage rec {
   pname = "bruno";
-  version = "1.40.1";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "usebruno";
     repo = "bruno";
     tag = "v${version}";
-    hash = "sha256-1QJjdvH3cjZJKDWnua7EeqVEXaMEqYcv44jqG/O0+a4=";
+    hash = "sha256-iKwmBkeyKlahzmPCPZ/S8XwIgTK6qD2XHiQkUu2nnZQ=";
 
     postFetch = ''
       ${lib.getExe npm-lockfile-fix} $out/package-lock.json
     '';
   };
 
-  npmDepsHash = "sha256-6L/SFdHykhBQgB7bi4w+y4Lc+uLIdM4WSmGS0H6Dz4U=";
+  npmDepsHash = "sha256-t6KZc48nS9hyQZdOS4lVgcMw9RyyK7jEmMjA41s4HaY=";
   npmFlags = [ "--legacy-peer-deps" ];
 
   nativeBuildInputs =
