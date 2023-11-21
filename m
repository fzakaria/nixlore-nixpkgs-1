From: "Andreas Fuchs" <asf@boinkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: Add lib.meta to the library functions ToC
Date: Tue, 21 Nov 2023 23:57:59 +0000
Message-ID: <269084.patch.dd027f27b752@nixpkgs.nixlore.dev>
In-Reply-To: <269084@nixpkgs.nixlore.dev>
References: <269084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269084/commits/dd027f27b752890251e43785993c923e3404e1f5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like a pretty easy-to-fix oversight, and it documents the
getExe function, which I never knew about until one day I saw a PR
using it. Let's include it in the manual.

(cherry picked from commit 0cdbf88f83ae3efd218e6b081a283a02111e7e03)
---
 doc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/doc/default.nix b/doc/default.nix
index 61bbd2ba8dc8..8f5def70a6e7 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -24,6 +24,7 @@ let
       { name = "cli"; description = "command-line serialization functions"; }
       { name = "gvariant"; description = "GVariant formatted string serialization functions"; }
       { name = "customisation"; description = "Functions to customise (derivation-related) functions, derivatons, or attribute sets"; }
+      { name = "meta"; description = "functions for derivation metadata"; }
     ];
   };
 
