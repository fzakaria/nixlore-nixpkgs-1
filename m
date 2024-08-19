From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] process-cpp: 3.0.1-unstable-2024-03-14 -> 3.0.2-unstable-2024-08-16
Date: Mon, 19 Aug 2024 20:54:59 +0000
Message-ID: <335917.patch.882c344272dc@nixpkgs.nixlore.dev>
In-Reply-To: <335917@nixpkgs.nixlore.dev>
References: <335917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335917/commits/882c344272dc9678dec758c730bb33fd083294f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/process-cpp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/process-cpp/package.nix b/pkgs/by-name/pr/process-cpp/package.nix
index 2a04e385c325..84dc549cb904 100644
--- a/pkgs/by-name/pr/process-cpp/package.nix
+++ b/pkgs/by-name/pr/process-cpp/package.nix
@@ -14,14 +14,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "process-cpp";
-  version = "3.0.1-unstable-2024-03-14";
+  version = "3.0.2-unstable-2024-08-16";
 
   src = fetchFromGitLab {
     domain = "gitlab.com";
     owner = "ubports";
     repo = "development/core/lib-cpp/process-cpp";
-    rev = "7b0a829abcbcdd25d949e5f9e2c26bb985a58b31";
-    hash = "sha256-Az+lSJ7uVR4pAWvOeah5vFtIPb12eKp0nAFF1qsHZXA=";
+    rev = "450d2f6ea0c05b7dcb3126c4f42b22725dc6ffad";
+    hash = "sha256-UCNmD5Ea2wnEwG9gkt88TaX0vfS4SCaIOPRMeNFx80Y=";
   };
 
   outputs = [
