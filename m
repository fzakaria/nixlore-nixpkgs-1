From: "Hugh O'Brien" <github@hughobrien.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] redumper: 438 -> 651
Date: Fri, 13 Dec 2024 04:51:21 +0000
Message-ID: <364796.patch.71e57f0f61fd@nixpkgs.nixlore.dev>
In-Reply-To: <364796@nixpkgs.nixlore.dev>
References: <364796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364796/commits/71e57f0f61fd123638d246cb7cb3e3a99888f50b
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redumper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/redumper/package.nix b/pkgs/by-name/re/redumper/package.nix
index 3c274746a38d..032e25aafba0 100644
--- a/pkgs/by-name/re/redumper/package.nix
+++ b/pkgs/by-name/re/redumper/package.nix
@@ -8,13 +8,13 @@
 
 llvmPackages.libcxxStdenv.mkDerivation (finalAttrs: {
   pname = "redumper";
-  version = "438";
+  version = "651";
 
   src = fetchFromGitHub {
     owner = "superg";
     repo = "redumper";
     tag = "build_${finalAttrs.version}";
-    hash = "sha256-Ft+fxrKt7Yue+JT6PydWIzwbKGBX/VzLjjsADD7mqy0=";
+    hash = "sha256-fnc4d1B7Ubu2IMHPDBXzrK0BWeCmPG/c03MEwxgKwxY=";
   };
 
   nativeBuildInputs = [
