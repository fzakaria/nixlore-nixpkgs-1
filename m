From: "Johannes Kirschbauer" <hsjobeki+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Apply suggestions from code review
Date: Fri, 29 Mar 2024 12:34:20 +0000
Message-ID: <299986.patch.4f2c6061549b@nixpkgs.nixlore.dev>
In-Reply-To: <299986@nixpkgs.nixlore.dev>
References: <299986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299986/commits/4f2c6061549bda7a8863daacaf269f52207db2f0
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @danielSidhion

Co-authored-by: Daniel Sidhion <DanielSidhion@users.noreply.github.com>
---
 lib/tests/misc.nix    | 2 +-
 lib/tests/systems.nix | 7 -------
 2 files changed, 1 insertion(+), 8 deletions(-)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index f19303fb06f6..039e0828550f 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -5,7 +5,7 @@
   error checking is limited to what `builtins.tryEval` can detect,
   which is `throw`'s and `abort`'s, without error messages.
 
-  If you need to test error messages or more complex evaluations,
+  If you need to test error messages or more complex evaluations, see
   `lib/tests/modules.sh`, `lib/tests/sources.sh` or `lib/tests/filesystem.sh` as examples.
 
   To run these tests:
diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
index ad0d67e55684..e142ff307fbd 100644
--- a/lib/tests/systems.nix
+++ b/lib/tests/systems.nix
@@ -19,13 +19,6 @@ let
 
     NOTE: This property is not guaranteed when `sys` was elaborated by a different
           version of Nixpkgs.
-
-
-    # Inputs
-
-    `sys`
-
-    : 1\. Function argument
   */
   toLosslessStringMaybe = sys:
     if lib.isString sys then sys
