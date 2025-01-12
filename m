From: "RungChungo" <155569880+RungChungo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/46] Update default.nix
Date: Sun, 12 Jan 2025 22:47:59 +0000
Message-ID: <373307.patch.74d921f5158f@nixpkgs.nixlore.dev>
In-Reply-To: <373307@nixpkgs.nixlore.dev>
References: <373307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373307/commits/74d921f5158f133598a8d5ab3becd2b2ababa97e
X-GitHub-Login: RungChungo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/coq-matrix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/coq-matrix/default.nix b/pkgs/development/coq-modules/coq-matrix/default.nix
index d00db52893a8..4d09e313e0ce 100644
--- a/pkgs/development/coq-modules/coq-matrix/default.nix
+++ b/pkgs/development/coq-modules/coq-matrix/default.nix
@@ -4,7 +4,7 @@
   coq
 }:
 mkCoqDerivation {
-  pname = "matrix";
+  pname = "coq-matrix";
   owner = "zhengpushi";
   defaultVersion = "1.0.6";
   release = {
