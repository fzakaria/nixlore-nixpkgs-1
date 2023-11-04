From: "Andreas Fuchs" <asf@boinkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: Add lib.meta to the library functions ToC
Date: Sat, 04 Nov 2023 15:49:08 +0000
Message-ID: <265478.patch.0cdbf88f83ae@nixpkgs.nixlore.dev>
In-Reply-To: <265478@nixpkgs.nixlore.dev>
References: <265478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265478/commits/0cdbf88f83ae3efd218e6b081a283a02111e7e03
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like a pretty easy-to-fix oversight, and it documents the
getExe function, which I never knew about until one day I saw a PR
using it. Let's include it in the manual.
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
 
