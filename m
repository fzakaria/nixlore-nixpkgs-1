From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] jot: update homepahe
Date: Sat, 22 Mar 2025 13:09:04 +0000
Message-ID: <392090.patch.c218d49a2218@nixpkgs.nixlore.dev>
In-Reply-To: <392090@nixpkgs.nixlore.dev>
References: <392090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392090/commits/c218d49a221809a5b01f89023a59bd51c1c07d3e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jo/jot/package.nix b/pkgs/by-name/jo/jot/package.nix
index 66a5ef590a68..bb0312f0208c 100644
--- a/pkgs/by-name/jo/jot/package.nix
+++ b/pkgs/by-name/jo/jot/package.nix
@@ -9,7 +9,7 @@ rustPlatform.buildRustPackage rec {
   version = "0.1.2";
 
   src = fetchFromGitHub {
-    owner = "araekiel";
+    owner = "shashwatah";
     repo = "jot";
     rev = "v${version}";
     sha256 = "sha256-Z8szd6ArwbGiHw7SeAah0LrrzUbcQYygX7IcPUYNxvM=";
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage rec {
 
   meta = with lib; {
     description = "Rapid note management for the terminal";
-    homepage = "https://github.com/araekiel/jot";
+    homepage = "https://github.com/shashwatah/jot";
     license = licenses.mit;
     maintainers = with maintainers; [ dit7ya ];
     mainProgram = "jt";
