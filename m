From: "Manuel Frischknecht" <manuel.frischknecht@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frogmouth: add missing `xdg` dependency
Date: Thu, 18 Jan 2024 20:23:11 +0000
Message-ID: <281861.patch.7b0b0116b63e@nixpkgs.nixlore.dev>
In-Reply-To: <281861@nixpkgs.nixlore.dev>
References: <281861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281861/commits/7b0b0116b63eb0373ace8674ee48f9da5c6e5008
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/frogmouth/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/text/frogmouth/default.nix b/pkgs/tools/text/frogmouth/default.nix
index 9ec9134c661e..3fb99f32aa17 100644
--- a/pkgs/tools/text/frogmouth/default.nix
+++ b/pkgs/tools/text/frogmouth/default.nix
@@ -32,6 +32,7 @@ python3.pkgs.buildPythonApplication rec {
     textual
     typing-extensions
     xdg-base-dirs
+    xdg
   ];
 
   pythonRelaxDeps = [
