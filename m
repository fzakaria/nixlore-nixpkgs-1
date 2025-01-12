From: "RungChungo" <155569880+RungChungo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/46] Update default.nix
Date: Sun, 12 Jan 2025 22:48:04 +0000
Message-ID: <373307.patch.1fcafbe3c489@nixpkgs.nixlore.dev>
In-Reply-To: <373307@nixpkgs.nixlore.dev>
References: <373307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373307/commits/1fcafbe3c48943b2ce3d417f213d2a5593c82947
X-GitHub-Login: RungChungo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/coq-matrix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/coq-matrix/default.nix b/pkgs/development/coq-modules/coq-matrix/default.nix
index 000caa9ac85f..534f6947ad3c 100644
--- a/pkgs/development/coq-modules/coq-matrix/default.nix
+++ b/pkgs/development/coq-modules/coq-matrix/default.nix
@@ -6,7 +6,7 @@
 mkCoqDerivation {
   pname = "matrix";
   owner = "zhengpushi";
-  repo = "https://github.com/zhengpushi/CoqMatrix":
+  repo = "CoqMatrix":
   defaultVersion = "1.0.6";
   release = {
     "1.0.6".sha256 = "sha256-Myxwy749ZCBpqia6bf91cMTyJn0nRzXskD7Ue8kc37c="
