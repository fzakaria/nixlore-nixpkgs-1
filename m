From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] famistudio: 4.5.4 -> 4.5.5
Date: Sat, 12 Dec 2026 09:10:15 +0000
Message-ID: <601208.patch.34c9349195d2@nixpkgs.nixlore.dev>
In-Reply-To: <601208@nixpkgs.nixlore.dev>
References: <601208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601208/commits/34c9349195d2ce651bc4da90082a61d5341e0802
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/famistudio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/famistudio/package.nix b/pkgs/by-name/fa/famistudio/package.nix
index fb2590044ab0..faacdf081d7e 100644
--- a/pkgs/by-name/fa/famistudio/package.nix
+++ b/pkgs/by-name/fa/famistudio/package.nix
@@ -30,13 +30,13 @@ let
 in
 buildDotnetModule (finalAttrs: {
   pname = "famistudio";
-  version = "4.5.4";
+  version = "4.5.5";
 
   src = fetchFromGitHub {
     owner = "BleuBleu";
     repo = "FamiStudio";
     tag = finalAttrs.version;
-    hash = "sha256-FfDOR5NnGw+hvdlQ3p6YBSaqyJiuqX9UmKrWFyqCb3M=";
+    hash = "sha256-wiiNxUuX7TLOGDg2+60e5GPJzPcl70tGHsLRlhJOGZw=";
   };
 
   __structuredAttrs = true;
