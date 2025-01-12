From: "RungChungo" <155569880+RungChungo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/46] Update default.nix
Date: Sun, 12 Jan 2025 22:48:03 +0000
Message-ID: <373307.patch.d54580a92d45@nixpkgs.nixlore.dev>
In-Reply-To: <373307@nixpkgs.nixlore.dev>
References: <373307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373307/commits/d54580a92d451fdb7e86806be97ab5be7e97b8d6
X-GitHub-Login: RungChungo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/coq-matrix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/coq-matrix/default.nix b/pkgs/development/coq-modules/coq-matrix/default.nix
index 62fc5e4c4ff2..000caa9ac85f 100644
--- a/pkgs/development/coq-modules/coq-matrix/default.nix
+++ b/pkgs/development/coq-modules/coq-matrix/default.nix
@@ -4,7 +4,7 @@
   coq
 }:
 mkCoqDerivation {
-  pname = "coq-matrix";
+  pname = "matrix";
   owner = "zhengpushi";
   repo = "https://github.com/zhengpushi/CoqMatrix":
   defaultVersion = "1.0.6";
