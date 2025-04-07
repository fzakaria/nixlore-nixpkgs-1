From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httpyac: 6.16.6 -> 6.16.7
Date: Mon, 07 Apr 2025 04:41:48 +0000
Message-ID: <396726.patch.b3a9dc5d8743@nixpkgs.nixlore.dev>
In-Reply-To: <396726@nixpkgs.nixlore.dev>
References: <396726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396726/commits/b3a9dc5d874317e0df9f4c4ecfef38c71b20d8bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httpyac/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ht/httpyac/package.nix b/pkgs/by-name/ht/httpyac/package.nix
index 8b12615f6e60..df8d7f93362d 100644
--- a/pkgs/by-name/ht/httpyac/package.nix
+++ b/pkgs/by-name/ht/httpyac/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage rec {
   pname = "httpyac";
-  version = "6.16.6";
+  version = "6.16.7";
 
   src = fetchFromGitHub {
     owner = "anweber";
     repo = "httpyac";
     tag = version;
-    hash = "sha256-JsrGoUZKo5/qjH+GKm5FBY19NE6KN7NhLpPvM8Cw97U=";
+    hash = "sha256-6qhKOb2AJrDhZLRU6vrDfuW9KED+5TLf4hHH/0iADeA=";
   };
 
-  npmDepsHash = "sha256-08RJ1lLIaTXi3JHGIFR44GbEqOGez7+VFQGlejZqgAI=";
+  npmDepsHash = "sha256-X3Yz+W7lijOLP+tEuO0JOpeOMOGdUYN6OpxPYHwFQEo=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
