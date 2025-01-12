From: "RungChungo" <155569880+RungChungo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/46] Update default.nix
Date: Sun, 12 Jan 2025 22:47:55 +0000
Message-ID: <373307.patch.881073abcf27@nixpkgs.nixlore.dev>
In-Reply-To: <373307@nixpkgs.nixlore.dev>
References: <373307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373307/commits/881073abcf27d669ee0d7a87cc3baca5ac97ca97
X-GitHub-Login: RungChungo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/matrix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/matrix/default.nix b/pkgs/development/coq-modules/matrix/default.nix
index 4d09e313e0ce..d00db52893a8 100644
--- a/pkgs/development/coq-modules/matrix/default.nix
+++ b/pkgs/development/coq-modules/matrix/default.nix
@@ -4,7 +4,7 @@
   coq
 }:
 mkCoqDerivation {
-  pname = "coq-matrix";
+  pname = "matrix";
   owner = "zhengpushi";
   defaultVersion = "1.0.6";
   release = {
