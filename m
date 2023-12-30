From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] yourkit-java: refine desktop item entries
Date: Sat, 30 Dec 2023 23:21:31 +0000
Message-ID: <277811.patch.0519b56a2a85@nixpkgs.nixlore.dev>
In-Reply-To: <277811@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811/commits/0519b56a2a8545f9224cd08a317617b996d99525
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yourkit-java/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/yourkit-java/default.nix b/pkgs/development/tools/yourkit-java/default.nix
index b60f0904de4f..648871f653dd 100644
--- a/pkgs/development/tools/yourkit-java/default.nix
+++ b/pkgs/development/tools/yourkit-java/default.nix
@@ -17,14 +17,14 @@ let
   version = "2023.9-b103";
 
   desktopItem = makeDesktopItem {
+    name = "YourKit Java Profiler";
+    desktopName = "YourKit Java Profiler " + version;
     type = "Application";
-    name = "Yourkit Java Profiler " + version;
     exec = "yourkit-java-profiler";
     icon = "yourkit-java-profiler";
     categories = [ "Development" "Java" "Profiling" ];
     terminal = false;
     startupWMClass = "YourKit Java Profiler";
-    desktopName = "YourKit Java Profiler";
   };
 in
 stdenv.mkDerivation rec {
