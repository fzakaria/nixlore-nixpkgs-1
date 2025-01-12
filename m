From: "RungChungo" <emmytragor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/46] Format according to RFD.
Date: Sun, 12 Jan 2025 22:48:30 +0000
Message-ID: <373307.patch.1277a31a3fa7@nixpkgs.nixlore.dev>
In-Reply-To: <373307@nixpkgs.nixlore.dev>
References: <373307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373307/commits/1277a31a3fa7b2272b58725cf0c33f5402f7318c
X-GitHub-Login: RungChungo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/coq-matrix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/coq-matrix/default.nix b/pkgs/development/coq-modules/coq-matrix/default.nix
index 21ab2f90673c..5e27550e5f78 100644
--- a/pkgs/development/coq-modules/coq-matrix/default.nix
+++ b/pkgs/development/coq-modules/coq-matrix/default.nix
@@ -2,7 +2,7 @@
   lib,
   mkCoqDerivation,
   coq,
-  version ? null
+  version ? null,
 }:
 mkCoqDerivation {
   pname = "matrix";
