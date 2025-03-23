From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esphome: 2025.3.0 -> 2025.3.1
Date: Sun, 23 Mar 2025 13:39:43 +0000
Message-ID: <392383.patch.1b4dfd9abecf@nixpkgs.nixlore.dev>
In-Reply-To: <392383@nixpkgs.nixlore.dev>
References: <392383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392383/commits/1b4dfd9abecf7429967596235a9b8a9e0a118235
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/esphome/esphome/releases/tag/2025.3.1
---
 pkgs/tools/misc/esphome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/esphome/default.nix b/pkgs/tools/misc/esphome/default.nix
index 5c5420b7a169..ddc6e398622c 100644
--- a/pkgs/tools/misc/esphome/default.nix
+++ b/pkgs/tools/misc/esphome/default.nix
@@ -22,14 +22,14 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "esphome";
-  version = "2025.3.0";
+  version = "2025.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     tag = version;
-    hash = "sha256-+KmWQPZok73DEs11C5wm5pQ6osy9SS9QNyaqBWsyulI=";
+    hash = "sha256-Gb+ihOlw5vtA0fVaCJGnyP+LM0AH9CUhgD9/jVYYWxo=";
   };
 
   build-systems = with python.pkgs; [
