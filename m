From: "Brenton Simpson" <appsforartists@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] handheld-daemon: 0.27 -> 1.0.8
Date: Sat, 30 Dec 2023 06:11:22 +0000
Message-ID: <277661.patch.52f22bfc57df@nixpkgs.nixlore.dev>
In-Reply-To: <277661@nixpkgs.nixlore.dev>
References: <277661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277661/commits/52f22bfc57dff00a93343e30a42e434b68062196
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handheld-daemon/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
index b8b14d85f45b..f590665a8292 100644
--- a/pkgs/by-name/ha/handheld-daemon/package.nix
+++ b/pkgs/by-name/ha/handheld-daemon/package.nix
@@ -3,18 +3,17 @@
 , hidapi
 , lib
 , python3
-,
 }:
 python3.pkgs.buildPythonApplication rec {
   pname = "handheld-daemon";
-  version = "0.2.7";
+  version = "1.0.8";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "hhd-dev";
     repo = "hhd";
-    rev = "ccae6b207cadfbdaef292270c4fc6c855f71ba03";
-    hash = "sha256-+tyiXOvZXLbomhgFRKUNKGbkkkOxQKdk/kjeWZ4pvO0=";
+    rev = "6cb83a9833eebc81bd27bed57eb68ece15cdd7a6";
+    hash = "sha256-YfBi5UKaB+v+eDI8rcvqkogAYRU2kTc0NqvakhKxBOE=";
   };
 
   pythonPath = with python3.pkgs; [
