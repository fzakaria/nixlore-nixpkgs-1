From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.mathcomp-word: use Coq
Date: Fri, 11 Dec 2026 21:36:18 +0000
Message-ID: <601032.patch.141889925a8f@nixpkgs.nixlore.dev>
In-Reply-To: <601032@nixpkgs.nixlore.dev>
References: <601032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601032/commits/141889925a8f2974ba7cbe9c9efa6dbcf1d94893
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/mathcomp-word/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/rocq-modules/mathcomp-word/default.nix b/pkgs/development/rocq-modules/mathcomp-word/default.nix
index 7542faca7684..10e5f173aed7 100644
--- a/pkgs/development/rocq-modules/mathcomp-word/default.nix
+++ b/pkgs/development/rocq-modules/mathcomp-word/default.nix
@@ -44,7 +44,7 @@ mkRocqDerivation {
   repo = "coqword";
   useDune = true;
 
-  useCoqifVersion = v: v != null && v != "dev" && lib.versions.isLe "4" v;
+  useCoq = true;
 
   releaseRev = v: "v${v}";
 
