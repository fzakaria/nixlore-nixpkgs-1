From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib: expose lib.trivial.fallback into lib top level
Date: Sun, 09 Feb 2025 11:27:50 +0000
Message-ID: <380605.patch.bf51fbc074ba@nixpkgs.nixlore.dev>
In-Reply-To: <380605@nixpkgs.nixlore.dev>
References: <380605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380605/commits/bf51fbc074baac50f5b73d69e331fa30822ea658
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index f931524002f2..083dc2baa195 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -75,7 +75,7 @@ let
       importJSON importTOML warn warnIf warnIfNot throwIf throwIfNot checkListOfEnum
       info showWarnings nixpkgsVersion version isInOldestRelease oldestSupportedReleaseIsAtLeast
       mod compare splitByAndCompare seq deepSeq lessThan add sub
-      functionArgs setFunctionArgs isFunction toFunction mirrorFunctionArgs
+      functionArgs fallback setFunctionArgs isFunction toFunction mirrorFunctionArgs
       fromHexString toHexString toBaseDigits inPureEvalMode isBool isInt pathExists
       genericClosure readFile;
     inherit (self.fixedPoints) fix fix' converge extends composeExtensions
