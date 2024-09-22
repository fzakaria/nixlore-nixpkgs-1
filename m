From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Sun, 22 Sep 2024 00:18:16 +0000
Message-ID: <343620.patch.9bfcb3b9836d@nixpkgs.nixlore.dev>
In-Reply-To: <343620@nixpkgs.nixlore.dev>
References: <343620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343620/commits/9bfcb3b9836d1eed166d31e511481aa92fdc0d8f
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/act/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ac/act/package.nix b/pkgs/by-name/ac/act/package.nix
index 7ad409df34f8..621a392fe2d7 100644
--- a/pkgs/by-name/ac/act/package.nix
+++ b/pkgs/by-name/ac/act/package.nix
@@ -5,11 +5,11 @@
 }:
 
 let
-  pname = "act";
   version = "0.2.67";
 in
 buildGoModule {
-  inherit pname version;
+  pname = "act";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "nektos";
