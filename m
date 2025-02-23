From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zapzap: 5.3.9 -> 6.0.1.3
Date: Sun, 23 Feb 2025 12:16:58 +0000
Message-ID: <384502.patch.aaff09ec5ba7@nixpkgs.nixlore.dev>
In-Reply-To: <384502@nixpkgs.nixlore.dev>
References: <384502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384502/commits/aaff09ec5ba7c655f9cac17a6da71a5d62bcc158
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zapzap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/za/zapzap/package.nix b/pkgs/by-name/za/zapzap/package.nix
index 09d4fd436d38..9df4cd831458 100644
--- a/pkgs/by-name/za/zapzap/package.nix
+++ b/pkgs/by-name/za/zapzap/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "zapzap";
-  version = "5.3.9";
+  version = "6.0.1.3";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "rafatosta";
     repo = "zapzap";
     tag = version;
-    hash = "sha256-AiFEuoMwVokAZya2rnSf5fYjCJyQQL3uD87NGFUMy6E=";
+    hash = "sha256-8F8BYQos05FHWSXO8Ok9oWQmQk3t+ZAS7xPKRzbmNb8=";
   };
 
   nativeBuildInputs = with python3Packages; [
@@ -56,7 +56,7 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://rtosta.com/zapzap-web/";
     mainProgram = "zapzap";
     license = licenses.gpl3Only;
-    changelog = "https://github.com/rafatosta/zapzap/releases/tag/${version}";
+    changelog = "https://github.com/rafatosta/zapzap/releases/tag/${src.tag}";
     maintainers = [ maintainers.eymeric ];
   };
 }
