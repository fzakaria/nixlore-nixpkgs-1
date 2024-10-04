From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] apulse: 0.1.13 -> 0.1.13-unstable-2024-05-11
Date: Fri, 04 Oct 2024 01:06:08 +0000
Message-ID: <346288.patch.e2449b699764@nixpkgs.nixlore.dev>
In-Reply-To: <346288@nixpkgs.nixlore.dev>
References: <346288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346288/commits/e2449b6997648e81f179c810c740f942b2df349b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With musl 1.2.5 support!
---
 pkgs/by-name/ap/apulse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/apulse/package.nix b/pkgs/by-name/ap/apulse/package.nix
index 79ee418b3bdf..b3cfcd746637 100644
--- a/pkgs/by-name/ap/apulse/package.nix
+++ b/pkgs/by-name/ap/apulse/package.nix
@@ -14,14 +14,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "apulse";
-  version = "0.1.13";
+  version = "0.1.13-unstable-2024-05-11";
 
   src = fetchFromGitHub {
     name = "apulse-source-${finalAttrs.version}";
     owner = "i-rinat";
     repo = "apulse";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-tlLdUyyajtnXAJXUuK4n5PWFRu9RM9jb+XjsApWBztw=";
+    rev = "74b7e472fac2f3c93ea26a2ba178cde24a94d6c4";
+    hash = "sha256-G7vTJxskO4HWfVNNFZjPG26Tx6TzdMeYhLOE9ejiVLY=";
   };
 
   outputs = [
