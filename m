From: "RungChungo" <155569880+RungChungo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/46] Update default.nix
Date: Sun, 12 Jan 2025 22:48:01 +0000
Message-ID: <373307.patch.f5b2fe5c3c2a@nixpkgs.nixlore.dev>
In-Reply-To: <373307@nixpkgs.nixlore.dev>
References: <373307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373307/commits/f5b2fe5c3c2a6e444fc0dc435716991ae5aeabce
X-GitHub-Login: RungChungo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/coq-matrix/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/coq-modules/coq-matrix/default.nix b/pkgs/development/coq-modules/coq-matrix/default.nix
index 4d09e313e0ce..39b5159d99f6 100644
--- a/pkgs/development/coq-modules/coq-matrix/default.nix
+++ b/pkgs/development/coq-modules/coq-matrix/default.nix
@@ -10,10 +10,6 @@ mkCoqDerivation {
   release = {
     "1.0.6".sha256 = "sha256-Myxwy749ZCBpqia6bf91cMTyJn0nRzXskD7Ue8kc37c="
   };
-  releaseRev = v: "v${v}";
-  installPhase = ''
-    make -f Makefile.coq COQMF_COQLIB=$out/lib/coq/${coq.coq-version}/ install
-  '';
   meta = {
     homepage = "https://github.com/zhengpushi/CoqMatrix";
     description = "Matrix math";
