From: "Karun Sandhu" <129101708+MrSom3body@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bemoji: 0.4.0 -> 0.4.0-unstable-2024-04-28
Date: Mon, 28 Apr 2025 17:13:31 +0000
Message-ID: <402578.patch.d48ec0c6b767@nixpkgs.nixlore.dev>
In-Reply-To: <402578@nixpkgs.nixlore.dev>
References: <402578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402578/commits/d48ec0c6b7679392f5d1d1ab43aa174c1380f671
X-GitHub-Login: MrSom3body
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bemoji/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/be/bemoji/package.nix b/pkgs/by-name/be/bemoji/package.nix
index a7b4215aceeb..eeaf794a7d24 100644
--- a/pkgs/by-name/be/bemoji/package.nix
+++ b/pkgs/by-name/be/bemoji/package.nix
@@ -3,16 +3,15 @@
   stdenvNoCC,
   fetchFromGitHub,
 }:
-
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "bemoji";
-  version = "0.4.0";
+  version = "0.4.0-unstable-2024-04-28";
 
   src = fetchFromGitHub {
     owner = "marty-oehme";
     repo = "bemoji";
-    tag = "v${version}";
-    hash = "sha256-HXwho0vRI9ZrUuDMicMH4ZNExY+zJfbrne2LMQmmHww=";
+    rev = "1b5e9c1284ede59d771bfd43780cc8f6f7446f38";
+    hash = "sha256-WD4oFq0NRZ0Dt/YamutM7iWz3fMRxCqwgRn/rcUsTIw=";
   };
 
   strictDeps = true;
