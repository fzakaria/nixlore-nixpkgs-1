From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/23] yourkit-java: add `%f` to desktop item's `exec`
Date: Sat, 30 Dec 2023 23:21:32 +0000
Message-ID: <277811.patch.d0d3241c3caa@nixpkgs.nixlore.dev>
In-Reply-To: <277811@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811/commits/d0d3241c3caa8a53df325e6471b3f1aafe122dfb
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yourkit-java/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/yourkit-java/default.nix b/pkgs/development/tools/yourkit-java/default.nix
index 648871f653dd..e2763df5463b 100644
--- a/pkgs/development/tools/yourkit-java/default.nix
+++ b/pkgs/development/tools/yourkit-java/default.nix
@@ -20,7 +20,7 @@ let
     name = "YourKit Java Profiler";
     desktopName = "YourKit Java Profiler " + version;
     type = "Application";
-    exec = "yourkit-java-profiler";
+    exec = "yourkit-java-profiler %f";
     icon = "yourkit-java-profiler";
     categories = [ "Development" "Java" "Profiling" ];
     terminal = false;
