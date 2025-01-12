From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] curtail: 1.11.1 -> 1.12.0
Date: Sun, 12 Jan 2025 20:25:36 +0000
Message-ID: <373277.patch.7d45d1bed505@nixpkgs.nixlore.dev>
In-Reply-To: <373277@nixpkgs.nixlore.dev>
References: <373277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373277/commits/7d45d1bed50524b0a733947186675869ad6018b3
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refs: a1f9903cc637a1e3199e827db9b1b81787ef7443
---
 pkgs/by-name/cu/curtail/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cu/curtail/package.nix b/pkgs/by-name/cu/curtail/package.nix
index 82eb25d5e8af..65fdf67934b8 100644
--- a/pkgs/by-name/cu/curtail/package.nix
+++ b/pkgs/by-name/cu/curtail/package.nix
@@ -21,14 +21,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "curtail";
-  version = "1.11.1";
+  version = "1.12.0";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "Huluti";
     repo = "Curtail";
-    rev = "refs/tags/${version}";
-    sha256 = "sha256-IpN1NMIT13icYnflkcZW+aSzw0Nau8UIOP38Kzji3bg=";
+    tag = version;
+    sha256 = "sha256-+TnGCLRJsdqdChqonHGuA4kUEiB9Mfc2aQttyt+uFnM=";
   };
 
   nativeBuildInputs = [
