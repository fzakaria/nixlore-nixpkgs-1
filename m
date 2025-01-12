From: "RungChungo" <155569880+RungChungo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/46] Update pkgs/development/coq-modules/coq-matrix/default.nix
Date: Sun, 12 Jan 2025 22:48:35 +0000
Message-ID: <373307.patch.fd245f3f31a5@nixpkgs.nixlore.dev>
In-Reply-To: <373307@nixpkgs.nixlore.dev>
References: <373307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373307/commits/fd245f3f31a5f425808827d25ef9fcb9ac7f1b8e
X-GitHub-Login: RungChungo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Vincent Laporte <vbgl@users.noreply.github.com>
---
 pkgs/development/coq-modules/coq-matrix/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/coq-modules/coq-matrix/default.nix b/pkgs/development/coq-modules/coq-matrix/default.nix
index 5e27550e5f78..524adaffaa8e 100644
--- a/pkgs/development/coq-modules/coq-matrix/default.nix
+++ b/pkgs/development/coq-modules/coq-matrix/default.nix
@@ -5,9 +5,8 @@
   version ? null,
 }:
 mkCoqDerivation {
-  pname = "matrix";
   owner = "zhengpushi";
-  repo = "CoqMatrix";
+  pname = "CoqMatrix";
   inherit version;
   defaultVersion =
     with lib.versions;
