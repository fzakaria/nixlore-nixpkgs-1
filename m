From: "RungChungo" <155569880+RungChungo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/46] Update default.nix
Date: Sun, 12 Jan 2025 22:47:53 +0000
Message-ID: <373307.patch.174d2b8e34db@nixpkgs.nixlore.dev>
In-Reply-To: <373307@nixpkgs.nixlore.dev>
References: <373307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373307/commits/174d2b8e34db91aaefb4f73b0f43c60c65ce6822
X-GitHub-Login: RungChungo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/matrix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/matrix/default.nix b/pkgs/development/coq-modules/matrix/default.nix
index b35a39c0eaab..4d09e313e0ce 100644
--- a/pkgs/development/coq-modules/matrix/default.nix
+++ b/pkgs/development/coq-modules/matrix/default.nix
@@ -4,7 +4,7 @@
   coq
 }:
 mkCoqDerivation {
-  pname = "matrix-coq";
+  pname = "coq-matrix";
   owner = "zhengpushi";
   defaultVersion = "1.0.6";
   release = {
