From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hugo: 0.170.1 -> 0.172.1
Date: Sat, 12 Dec 2026 10:55:23 +0000
Message-ID: <601240.patch.2d4ec7d70562@nixpkgs.nixlore.dev>
In-Reply-To: <601240@nixpkgs.nixlore.dev>
References: <601240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601240/commits/2d4ec7d70562a4c1e5634189611a66125adbf234
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gohugoio/hugo/compare/v0.170.1...v0.172.1

Changelog: https://github.com/gohugoio/hugo/releases/tag/v0.172.1
---
 pkgs/by-name/hu/hugo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hugo/package.nix b/pkgs/by-name/hu/hugo/package.nix
index 0c722b8f7078..8f9204a65ac1 100644
--- a/pkgs/by-name/hu/hugo/package.nix
+++ b/pkgs/by-name/hu/hugo/package.nix
@@ -11,16 +11,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "hugo";
-  version = "0.170.1";
+  version = "0.172.1";
 
   src = fetchFromGitHub {
     owner = "gohugoio";
     repo = "hugo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1zE/qVOWdLvxAFiRBLyTPVC/WQCmBNO+55aOO4m4Y0s=";
+    hash = "sha256-CGXQnRQ7ftbbatG6wLQAp6eST48BsJdX3bW+cy6vII8=";
   };
 
-  vendorHash = "sha256-/V+JOA9TioksRWouV34Shf2PWX0+t4D1qfAetUghkGg=";
+  vendorHash = "sha256-n7IQLHus14p6QHAnJ06wFYvDvw+Ktd7CJB4/lyrdOvk=";
 
   checkFlags =
     let
