From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] convertall: 1.0.1 -> 1.0.2
Date: Sat, 28 Jun 2025 01:02:24 +0000
Message-ID: <420666.patch.af60da0aa1b7@nixpkgs.nixlore.dev>
In-Reply-To: <420666@nixpkgs.nixlore.dev>
References: <420666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420666/commits/af60da0aa1b786aa5c652dd0d619ae2fe8dafb9a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/convertall/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/misc/convertall/default.nix b/pkgs/applications/science/misc/convertall/default.nix
index db2bf013b5f0..93dab99a2454 100644
--- a/pkgs/applications/science/misc/convertall/default.nix
+++ b/pkgs/applications/science/misc/convertall/default.nix
@@ -6,13 +6,13 @@
 
 flutter329.buildFlutterApplication rec {
   pname = "convertall";
-  version = "1.0.1";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "doug-101";
     repo = "ConvertAll";
     tag = "v${version}";
-    hash = "sha256-wsSe7dVjEgLDOIavcMzdxW9LKZcZPaQMcw4RhsPS0jU=";
+    hash = "sha256-esc2xhL0Jx5SaqM0GnnVzdtnSN9bX8zln66We/2RqoA=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
