From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansel: 0-unstable-2025-02-06 -> 0-unstable-2025-02-19
Date: Fri, 21 Feb 2025 05:02:32 +0000
Message-ID: <383840.patch.54234bc7e253@nixpkgs.nixlore.dev>
In-Reply-To: <383840@nixpkgs.nixlore.dev>
References: <383840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383840/commits/54234bc7e253d56dccd207b1c8c062e5e0ba0dcf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index 14858b7fa404..4193b5647120 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -78,13 +78,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "ansel";
-  version = "0-unstable-2025-02-06";
+  version = "0-unstable-2025-02-19";
 
   src = fetchFromGitHub {
     owner = "aurelienpierreeng";
     repo = "ansel";
-    rev = "701595ea91c366572c1ebefdd0464c94bd588d99";
-    hash = "sha256-139YRDTuw4JGM1+EkWuskojNQzRvPequTl/LcUM+AW4=";
+    rev = "9242d5a5b8b72f69acc8f7dd73347219468769f8";
+    hash = "sha256-zZ3z6bkrOJVcLgvhyWpFQAUP2yayipN7JkRnMKqW58A=";
     fetchSubmodules = true;
   };
 
