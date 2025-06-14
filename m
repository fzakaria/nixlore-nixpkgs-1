From: "botnk" <github-botnk@korz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] shader-slang: 2025.10.4 -> 2025.10.5
Date: Sat, 14 Jun 2025 20:29:16 +0000
Message-ID: <416790.patch.fe25eab4ccba@nixpkgs.nixlore.dev>
In-Reply-To: <416790@nixpkgs.nixlore.dev>
References: <416790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416790/commits/fe25eab4ccbaef602448d231ce67e20d9f796e0e
X-GitHub-Login: botnk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/shader-slang/slang/releases/tag/v2025.10.5
---
 pkgs/by-name/sh/shader-slang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shader-slang/package.nix b/pkgs/by-name/sh/shader-slang/package.nix
index f569ad8ce880..356e808d16af 100644
--- a/pkgs/by-name/sh/shader-slang/package.nix
+++ b/pkgs/by-name/sh/shader-slang/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shader-slang";
-  version = "2025.10.4";
+  version = "2025.10.5";
 
   src = fetchFromGitHub {
     owner = "shader-slang";
     repo = "slang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+MWL2Bl9V/pPH/UK/4zTNSz6z/7BLvFSFNxzHJnb6nw=";
+    hash = "sha256-k5RcV0tSq26JjOgQg5LrZAFhBqlIvmT34yaPQPTRyGw=";
     fetchSubmodules = true;
   };
 
