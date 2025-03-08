From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exist-db: init at 6.3.0
Date: Sat, 08 Mar 2025 10:26:13 +0000
Message-ID: <386980.c2708191632@nixpkgs.nixlore.dev>
In-Reply-To: <386980@nixpkgs.nixlore.dev>
References: <386980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386980#issuecomment-2708191632
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The git repo seems to have changed the commit referenced by that version. I had to apply this patch to get it to build:

```diff
diff --git a/pkgs/by-name/ex/exist-db/package.nix b/pkgs/by-name/ex/exist-db/package.nix
index 9f3ff90d779d..4713fd308f8b 100644
--- a/pkgs/by-name/ex/exist-db/package.nix
+++ b/pkgs/by-name/ex/exist-db/package.nix
@@ -25,7 +25,7 @@ maven.buildMavenPackage rec {
     owner = "eXist-db";
     repo = "exist";
     tag = "eXist-${version}";
-    hash = "sha256-NdE15sS/U8ae17JUV+YplYnZuzaa0ZCqyxgj8oAq9uk=";
+    hash = "sha256-W1vBM7mSpLropobQzDYijOBpWQU61CoXS8/FUV+/64s=";
     leaveDotGit = true;
   };
 ```
