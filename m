From: "botnk" <github-botnk@korz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] shader-slang: 2025.11 -> 2025.11.1
Date: Sat, 14 Jun 2025 20:29:18 +0000
Message-ID: <416790.patch.2020232a8e5a@nixpkgs.nixlore.dev>
In-Reply-To: <416790@nixpkgs.nixlore.dev>
References: <416790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416790/commits/2020232a8e5adb0601ddc7ecf408206cb4d85e2a
X-GitHub-Login: botnk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/shader-slang/slang/releases/tag/v2025.11.1
---
 pkgs/by-name/sh/shader-slang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shader-slang/package.nix b/pkgs/by-name/sh/shader-slang/package.nix
index f32f46f0a137..184a3ab066ab 100644
--- a/pkgs/by-name/sh/shader-slang/package.nix
+++ b/pkgs/by-name/sh/shader-slang/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shader-slang";
-  version = "2025.11";
+  version = "2025.11.1";
 
   src = fetchFromGitHub {
     owner = "shader-slang";
     repo = "slang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J10xOB4dR4l32yXmEcM8ZvMiV3kZ0cP2L2czpT9D7Jo=";
+    hash = "sha256-Eun+MwZxRKvod7EbS7gq4YZaCtGiYK0rYuiCZxO6F0A=";
     fetchSubmodules = true;
   };
 
