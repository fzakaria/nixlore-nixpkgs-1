From: "Lucie" <135951230+lweqx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rocqPackages.rocq-elpi: 2.5.0 -> 2.5.2
Date: Mon, 12 May 2025 13:49:21 +0000
Message-ID: <406462.patch.0ac78f1c3966@nixpkgs.nixlore.dev>
In-Reply-To: <406462@nixpkgs.nixlore.dev>
References: <406462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406462/commits/0ac78f1c39661c2f7a4f9d34c9e8f65ee437e58e
X-GitHub-Login: lweqx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/rocq-elpi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocq-modules/rocq-elpi/default.nix b/pkgs/development/rocq-modules/rocq-elpi/default.nix
index 74b02ce3e1e2..38415e85db37 100644
--- a/pkgs/development/rocq-modules/rocq-elpi/default.nix
+++ b/pkgs/development/rocq-modules/rocq-elpi/default.nix
@@ -31,10 +31,10 @@ let
     defaultVersion = lib.switch rocq-core.rocq-version [
       {
         case = "9.0";
-        out = "2.5.0";
+        out = "2.5.2";
       }
     ] null;
-    release."2.5.0".sha256 = "sha256-Z5xjO83X/ZoTQlWnVupGXPH3HuJefr57Kv128I0dltg=";
+    release."2.5.2".sha256 = "sha256-lLzjPrbVB3rrqox528YiheUb0u89R84Xmrgkn0oplOs=";
     releaseRev = v: "v${v}";
 
     mlPlugin = true;
