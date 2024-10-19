From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unifi8: 8.4.62 -> 8.5.6
Date: Sat, 19 Oct 2024 00:41:27 +0000
Message-ID: <349668.patch.c117efc87c65@nixpkgs.nixlore.dev>
In-Reply-To: <349668@nixpkgs.nixlore.dev>
References: <349668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349668/commits/c117efc87c659db193d28d1d547248f0f69003ec
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8cb0425b5b7f059c30c43a35aa7ee524936c1dae)
---
 pkgs/servers/unifi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/unifi/default.nix b/pkgs/servers/unifi/default.nix
index 1c7684f273a9..f233d6242d94 100644
--- a/pkgs/servers/unifi/default.nix
+++ b/pkgs/servers/unifi/default.nix
@@ -54,8 +54,8 @@ in rec {
   };
 
   unifi8 = generic {
-    version = "8.4.62";
-    suffix = "-i3q2j125cz";
-    sha256 = "sha256-7qEk6zpihJfgxCoVa8fVSMZN87sHG5XhWpuZoBvB5QU=";
+    version = "8.5.6";
+    suffix = "-1x29lm155t";
+    sha256 = "sha256-ZpCoE8OPb3FcKzf7Nurf9q+g2BpbjZcp1LvWOsV/tpA=";
   };
 }
