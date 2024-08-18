From: "Rouven Seifert" <rouven@rfive.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dracula-icon-theme: unstable-2021-07-21 -> unstable-2024-05-26
Date: Sun, 18 Aug 2024 12:49:46 +0000
Message-ID: <335599.patch.6399a3075b05@nixpkgs.nixlore.dev>
In-Reply-To: <335599@nixpkgs.nixlore.dev>
References: <335599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335599/commits/6399a3075b0572125c263b9bacd572efcbe19b1f
X-GitHub-Login: rouven0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/dracula-icon-theme/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/icons/dracula-icon-theme/default.nix b/pkgs/data/icons/dracula-icon-theme/default.nix
index d09037cad114..4a6fe773f471 100644
--- a/pkgs/data/icons/dracula-icon-theme/default.nix
+++ b/pkgs/data/icons/dracula-icon-theme/default.nix
@@ -2,13 +2,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "dracula-icon-theme";
-  version = "unstable-2021-07-21";
+  version = "0-unstable-2024-05-26";
 
   src = fetchFromGitHub {
     owner = "m4thewz";
     repo = "dracula-icons";
-    rev = "2d3c83caa8664e93d956cfa67a0f21418b5cdad8";
-    hash = "sha256-GY+XxTM22jyNq8kaB81zNfHRhfXujArFcyzDa8kjxCQ=";
+    rev = "6232e5217429a3ae6396c9e054f5338cecdbb7a5";
+    hash = "sha256-u2cIUTLWYs8VIqg6ZAUyz0nmzuFAZC4oh7bE67+B1Vg=";
   };
 
   nativeBuildInputs = [
