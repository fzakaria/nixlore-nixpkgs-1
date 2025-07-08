From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.rocq-elpi: 2.5.2 -> 2.6.0
Date: Tue, 08 Jul 2025 13:50:41 +0000
Message-ID: <423485.patch.9e47fd8683fd@nixpkgs.nixlore.dev>
In-Reply-To: <423485@nixpkgs.nixlore.dev>
References: <423485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423485/commits/9e47fd8683fdee769d5faf1f9c25bcd842a5a311
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/rocq-elpi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocq-modules/rocq-elpi/default.nix b/pkgs/development/rocq-modules/rocq-elpi/default.nix
index ea6ce3f6595e..c38463ce1be8 100644
--- a/pkgs/development/rocq-modules/rocq-elpi/default.nix
+++ b/pkgs/development/rocq-modules/rocq-elpi/default.nix
@@ -33,9 +33,9 @@ let
         case = case: out: { inherit case out; };
       in
       lib.switch rocq-core.rocq-version [
-        (case ("9.0") "2.5.2")
+        (case ("9.0") "2.6.0")
       ] null;
-    release."2.5.2".sha256 = "sha256-lLzjPrbVB3rrqox528YiheUb0u89R84Xmrgkn0oplOs=";
+    release."2.6.0".sha256 = "sha256-23BHq1NFUkI3ayXnGUwiGFySLyY3EuH4RyMgAhQqI4g=";
     releaseRev = v: "v${v}";
 
     mlPlugin = true;
