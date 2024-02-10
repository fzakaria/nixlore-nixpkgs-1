From: "Harsh Shandilya" <me@msfjarvis.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradle_7: 7.6.3 -> 7.6.4
Date: Sat, 10 Feb 2024 12:44:18 +0000
Message-ID: <287762.patch.939253082d5e@nixpkgs.nixlore.dev>
In-Reply-To: <287762@nixpkgs.nixlore.dev>
References: <287762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287762/commits/939253082d5e9e2f9f63d61f6b75e4cdcdd8faa4
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 083c74020aedbd54f8d71b3ade009bdf4f6ca731)
---
 pkgs/development/tools/build-managers/gradle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 9da89e890ce0..a827c2c347bf 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -135,9 +135,9 @@ rec {
   };
 
   gradle_7 = gen {
-    version = "7.6.3";
+    version = "7.6.4";
     nativeVersion = "0.22-milestone-25";
-    sha256 = "1b6gk0yiyvf86vigd05mz7ryqs8yrpswk9bmpwrnqcp45r3jw33l";
+    sha256 = "1ccvmy09n0siw09x3527kq8qhwxnigrpf7392fmmgxd0rhrxmldy";
     defaultJava = jdk17;
   };
 
