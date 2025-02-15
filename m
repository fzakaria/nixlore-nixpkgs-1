From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] tasks: update source repository owner
Date: Sat, 15 Feb 2025 15:12:54 +0000
Message-ID: <382336.patch.9592b65426b7@nixpkgs.nixlore.dev>
In-Reply-To: <382336@nixpkgs.nixlore.dev>
References: <382336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382336/commits/9592b65426b7bc647476c09c8062e786fe25c505
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tasks/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tasks/package.nix b/pkgs/by-name/ta/tasks/package.nix
index 3d6490f31f04..c1deb5f03f25 100644
--- a/pkgs/by-name/ta/tasks/package.nix
+++ b/pkgs/by-name/ta/tasks/package.nix
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage rec {
   version = "0.1.0";
 
   src = fetchFromGitHub {
-    owner = "edfloreshz";
+    owner = "cosmic-utils";
     repo = "tasks";
     tag = version;
     hash = "sha256-0bXzeKnJ5MIl7vCo+7kyXm3L6QrCdm5sPreca1SPi8U=";
@@ -89,7 +89,7 @@ rustPlatform.buildRustPackage rec {
 
   meta = {
     description = "Simple task management application for the COSMIC desktop";
-    homepage = "https://github.com/edfloreshz/tasks";
+    homepage = "https://github.com/cosmic-utils/tasks";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ GaetanLepage ];
     platforms = lib.platforms.linux;
