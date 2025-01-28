From: "Ivy Fan-Chiang" <dev@ivyfanchiang.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] detect-it-easy: add aarch64-linux
Date: Tue, 28 Jan 2025 18:38:45 +0000
Message-ID: <377608.patch.40d691e47d6b@nixpkgs.nixlore.dev>
In-Reply-To: <377608@nixpkgs.nixlore.dev>
References: <377608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377608/commits/40d691e47d6b0fd2639215a0810321fa2bc42570
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c561fb91a7c6861dddf613f93d5e781c2cadaf12)
---
 pkgs/by-name/de/detect-it-easy/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/detect-it-easy/package.nix b/pkgs/by-name/de/detect-it-easy/package.nix
index 105529041352..df1eeece456a 100644
--- a/pkgs/by-name/de/detect-it-easy/package.nix
+++ b/pkgs/by-name/de/detect-it-easy/package.nix
@@ -62,7 +62,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/horsicq/Detect-It-Easy";
     changelog = "https://github.com/horsicq/Detect-It-Easy/blob/master/changelog.txt";
     maintainers = with lib.maintainers; [ ivyfanchiang ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
     license = lib.licenses.mit;
   };
 })
