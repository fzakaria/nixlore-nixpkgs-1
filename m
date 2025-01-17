From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.posix-base: 2.0.2 -> 2.2.0
Date: Fri, 17 Jan 2025 01:48:51 +0000
Message-ID: <374424.patch.c9f50d1d045a@nixpkgs.nixlore.dev>
In-Reply-To: <374424@nixpkgs.nixlore.dev>
References: <374424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374424/commits/c9f50d1d045a7f09e99258993bff5df94c8baeb3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/posix/base.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/posix/base.nix b/pkgs/development/ocaml-modules/posix/base.nix
index 449eb5736da2..7bdf8f0dd5a9 100644
--- a/pkgs/development/ocaml-modules/posix/base.nix
+++ b/pkgs/development/ocaml-modules/posix/base.nix
@@ -8,13 +8,13 @@
 
 buildDunePackage rec {
   pname = "posix-base";
-  version = "2.0.2";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "savonet";
     repo = "ocaml-posix";
     rev = "v${version}";
-    hash = "sha256-xxNaPJZdcW+KnT7rYUuC7ZgmHtXTppZG2BOmpKweC/U=";
+    hash = "sha256-JKJIiuo4lW8DmcK1mJlT22784J1NS2ig860jDbRIjIo=";
   };
 
   duneVersion = "3";
