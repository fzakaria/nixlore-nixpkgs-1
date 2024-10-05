From: "mesflit" <84642884+mesflit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update package.nix
Date: Sat, 05 Oct 2024 15:21:39 +0000
Message-ID: <346687.patch.8ee98565079f@nixpkgs.nixlore.dev>
In-Reply-To: <346687@nixpkgs.nixlore.dev>
References: <346687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346687/commits/8ee98565079fe1376b213ccd016726d40a70ebbb
X-GitHub-Login: mesflit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/searxng/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
index 4270088a5d29..ebb545933a1d 100644
--- a/pkgs/by-name/se/searxng/package.nix
+++ b/pkgs/by-name/se/searxng/package.nix
@@ -8,13 +8,13 @@
 python3.pkgs.toPythonModule (
   python3.pkgs.buildPythonApplication rec {
     pname = "searxng";
-    version = "0-unstable-2024-06-19";
+    version = "0-unstable-2024-10-05";
 
     src = fetchFromGitHub {
       owner = "searxng";
       repo = "searxng";
-      rev = "acf3f109b2a99a5e6f25f5f2975016a36673c6ef";
-      hash = "sha256-NdFnB5JEaWo7gt+RwxKxkVtEL8uGLlc4z0ROHN+zoL4=";
+      rev = "e7a4d7d7c3d688b69737f2b1ecd23571f5e3a0b9";
+      hash = "sha256-JfcB19Tfk5e7DyArzz9TNjidOZjkSxTLEU3ZhE105qs=";
     };
 
     postPatch = ''
