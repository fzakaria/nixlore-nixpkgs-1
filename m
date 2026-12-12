From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emhash: 1.3.0 -> 1.4.1
Date: Sat, 12 Dec 2026 18:06:23 +0000
Message-ID: <601448.patch.26ac5ab85fcc@nixpkgs.nixlore.dev>
In-Reply-To: <601448@nixpkgs.nixlore.dev>
References: <601448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601448/commits/26ac5ab85fcc08a09c808b4a46b29b6ffdfeb39d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emhash/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/em/emhash/package.nix b/pkgs/by-name/em/emhash/package.nix
index e10df241c0e6..4466ab545d81 100644
--- a/pkgs/by-name/em/emhash/package.nix
+++ b/pkgs/by-name/em/emhash/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "emhash";
-  version = "1.3.0";
+  version = "1.4.1";
 
   src = fetchFromGitHub {
     owner = "ktprime";
     repo = "emhash";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qBKAC+bL7WkqihRqDbgScbHedUOIOEDlEhdRaY3mugo=";
+    hash = "sha256-HYZkdiFQJxm5Z5HNHQst4qJSRajlGZSxzgqvtjlluDQ=";
   };
 
   strictDeps = true;
