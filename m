From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/30] theia-ide: from 1.62.200 -> 1.63.200
Date: Mon, 30 Jun 2025 15:14:50 +0000
Message-ID: <421273.patch.627c3fbfa052@nixpkgs.nixlore.dev>
In-Reply-To: <421273@nixpkgs.nixlore.dev>
References: <421273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421273/commits/627c3fbfa0524dc838bb49de186af0e083494ec6
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia-ide/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/th/theia-ide/package.nix b/pkgs/by-name/th/theia-ide/package.nix
index 13193cd4714e..d892bfde9601 100644
--- a/pkgs/by-name/th/theia-ide/package.nix
+++ b/pkgs/by-name/th/theia-ide/package.nix
@@ -63,7 +63,7 @@ in
 stdenv.mkDerivation rec {
   # Do NOT use this anywhere other than nixpkgs related things
   pname = "theia-ide";
-  version = "1.62.200";
+  version = "1.63.200";
 
   # executableName = artifactName;  # "TheiaIDE" ?
 
@@ -71,13 +71,13 @@ stdenv.mkDerivation rec {
     owner = "eclipse-theia";
     repo = "theia-ide";
     tag = "v${version}";
-    hash = "sha256-hjg+UEu+c4Mt7M34KZGxoYcHVR6hzs38/vZzOYPttJs=";
+    hash = "sha256-jVEJF1Z+NUf5UJEbRpinZVO/eZNVA3Y0iJw/QCvvS6g=";
   };
   # src = ./.;
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = src + "/yarn.lock";
-    hash = "sha256-/EdYMau3I+xgmbU6IuKRa6cNDyvqJLPVgHkPn0yS46I=";
+    hash = "sha256-zbUegHSYrN3fDdlFBGh5DS1ohMuqb6GaaG67uQFDZJc=";
   };
 
   env = {
