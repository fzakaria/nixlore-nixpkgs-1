From: "Johannes Kirschbauer" <hsjobeki+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] defintion list fixes lib/filesystem.nix
Date: Thu, 16 May 2024 14:20:04 +0000
Message-ID: <312222.patch.48f3fb869a05@nixpkgs.nixlore.dev>
In-Reply-To: <312222@nixpkgs.nixlore.dev>
References: <312222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312222/commits/48f3fb869a058685eb10b5b61a9f0f89092086ea
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Daniel Sidhion <DanielSidhion@users.noreply.github.com>
---
 lib/filesystem.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index f64222e349f1..5a78bcca4ebd 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -310,21 +310,21 @@ in
 
     Structured function argument
 
-    : callPackage
+    : Attribute set containing the following attributes.
+      Additional attributes are ignored.
+
+      `callPackage`
 
       : `pkgs.callPackage`
 
         Type: `Path -> AttrSet -> a`
 
-    : directory
+      `directory`
 
       : The directory to read package files from
 
         Type: `Path`
 
-    : `...`
-      : Additional attributes are ignored
-
 
     # Type
 
