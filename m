From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freeplane: use Gradle 8
Date: Mon, 25 Nov 2024 07:43:25 +0000
Message-ID: <358907.patch.033d2e3a6a0a@nixpkgs.nixlore.dev>
In-Reply-To: <358907@nixpkgs.nixlore.dev>
References: <358907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358907/commits/033d2e3a6a0a6aba729b71d73213acc5cbbac30c
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgraded upstream in
https://github.com/freeplane/freeplane/commit/dc4421370c8e17b9a79f2218a579a1b8b7afd650.

"Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0."
---
 pkgs/by-name/fr/freeplane/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freeplane/package.nix b/pkgs/by-name/fr/freeplane/package.nix
index 1d9a60984dfe..a92d25976e3f 100644
--- a/pkgs/by-name/fr/freeplane/package.nix
+++ b/pkgs/by-name/fr/freeplane/package.nix
@@ -5,7 +5,7 @@
   makeBinaryWrapper,
   makeDesktopItem,
   jdk17,
-  gradle_7,
+  gradle_8,
   which,
 }:
 
@@ -14,7 +14,7 @@ let
   version = "1.12.8";
 
   jdk = jdk17;
-  gradle = gradle_7;
+  gradle = gradle_8;
 
   src = fetchFromGitHub {
     owner = "freeplane";
