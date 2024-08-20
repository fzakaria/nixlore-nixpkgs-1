From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nil: 2023-08-09 -> 2024-08-06
Date: Tue, 20 Aug 2024 16:50:20 +0000
Message-ID: <336108.patch.523a7ff741c6@nixpkgs.nixlore.dev>
In-Reply-To: <336108@nixpkgs.nixlore.dev>
References: <336108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336108/commits/523a7ff741c61f93f98dbb3282bd6d1120e73883
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/oxalica/nil/compare/2023-08-09...2024-08-06

Changelog: https://github.com/oxalica/nil/releases/tag/2024-08-06
---
 pkgs/development/tools/language-servers/nil/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/language-servers/nil/default.nix b/pkgs/development/tools/language-servers/nil/default.nix
index e62f445aa5ba..71ee69ac6199 100644
--- a/pkgs/development/tools/language-servers/nil/default.nix
+++ b/pkgs/development/tools/language-servers/nil/default.nix
@@ -2,19 +2,19 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "nil";
-  version = "2023-08-09";
+  version = "2024-08-06";
 
   src = fetchFromGitHub {
     owner = "oxalica";
     repo = pname;
     rev = version;
-    hash = "sha256-fZ8KfBMcIFO/R7xaWtB85SFeuUjb9SCH8fxYBnY8068=";
+    hash = "sha256-DqsN/VkYVr4M0PVRQKXPPOTaind5miYZURIYqM4MxYM=";
   };
 
-  cargoHash = "sha256-lyKPmzuZB9rCBI9JxhxlyDtNHLia8FXGnSgV+D/dwgo=";
+  cargoHash = "sha256-E4wmVunaX5SeBlXaLEpzMZ+IY0YVeJ1NORPo9msHr6M=";
 
   nativeBuildInputs = [
-    (lib.getBin nixVersions.nix_2_23)
+    (lib.getBin nixVersions.latest)
   ];
 
   env.CFG_RELEASE = version;
