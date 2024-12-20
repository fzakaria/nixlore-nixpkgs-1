From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.customisation: remove dead code
Date: Fri, 20 Dec 2024 17:48:58 +0000
Message-ID: <366879.patch.e5a9567c3ad7@nixpkgs.nixlore.dev>
In-Reply-To: <366879@nixpkgs.nixlore.dev>
References: <366879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366879/commits/e5a9567c3ad7bc88a71a9104a8627ddf87624c96
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove unneeded function inheritance in the let-in block.
---
 lib/customisation.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index fe78225703a8..be6585d5fa6e 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -30,8 +30,6 @@ let
     seq
     flatten
     deepSeq
-    warnIf
-    isInOldestRelease
     extends
     ;
   inherit (lib.strings) levenshtein levenshteinAtMost;
