From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jailer: 17.2.1 -> 17.3.5
Date: Mon, 24 Aug 2026 17:29:19 +0000
Message-ID: <556132.patch.c9761e6ded37@nixpkgs.nixlore.dev>
In-Reply-To: <556132@nixpkgs.nixlore.dev>
References: <556132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556132/commits/c9761e6ded375cda7a8a0f72617aa5bd1dadf0bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jailer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jailer/package.nix b/pkgs/by-name/ja/jailer/package.nix
index 1c10f1591f9b..4be258fefad3 100644
--- a/pkgs/by-name/ja/jailer/package.nix
+++ b/pkgs/by-name/ja/jailer/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jailer";
-  version = "17.2.1";
+  version = "17.3.5";
 
   src = fetchFromGitHub {
     owner = "Wisser";
     repo = "Jailer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/9VXlvoUU0fMQAOucL3GtaPDSpw5cUSZ97MS3owFj6Y=";
+    hash = "sha256-5iwptJWWgVQcdnmgfgrGK6uR66TrtifCmzy3JLunetU=";
   };
 
   nativeBuildInputs = [
