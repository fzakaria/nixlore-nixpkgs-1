From: "Lucie" <135951230+lweqx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.rocq-elpi: 2.5.1 -> 2.5.2
Date: Wed, 14 May 2025 14:46:30 +0000
Message-ID: <407042.patch.dc9965bd859c@nixpkgs.nixlore.dev>
In-Reply-To: <407042@nixpkgs.nixlore.dev>
References: <407042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407042/commits/dc9965bd859caa7b75543b136fbfc95092d951ab
X-GitHub-Login: lweqx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/rocq-elpi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocq-modules/rocq-elpi/default.nix b/pkgs/development/rocq-modules/rocq-elpi/default.nix
index a4c97316664a..38415e85db37 100644
--- a/pkgs/development/rocq-modules/rocq-elpi/default.nix
+++ b/pkgs/development/rocq-modules/rocq-elpi/default.nix
@@ -31,10 +31,10 @@ let
     defaultVersion = lib.switch rocq-core.rocq-version [
       {
         case = "9.0";
-        out = "2.5.1";
+        out = "2.5.2";
       }
     ] null;
-    release."2.5.1".sha256 = "sha256-vw18iPPoI44tM8C05Wj4YvFAi1jjfyjZ90dbxX4NgQM=";
+    release."2.5.2".sha256 = "sha256-lLzjPrbVB3rrqox528YiheUb0u89R84Xmrgkn0oplOs=";
     releaseRev = v: "v${v}";
 
     mlPlugin = true;
