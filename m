From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starry: 2.0.2 -> 2.1.0
Date: Fri, 15 Mar 2024 05:56:29 +0000
Message-ID: <296076.patch.bb9513cfd2c4@nixpkgs.nixlore.dev>
In-Reply-To: <296076@nixpkgs.nixlore.dev>
References: <296076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296076/commits/bb9513cfd2c41d9e29e5e4512ff8d41b169a3281
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://diff.rs/starry/2.0.2/2.1.0
Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/tools/misc/starry/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/starry/default.nix b/pkgs/tools/misc/starry/default.nix
index a59fb3127f17..d36684100d79 100644
--- a/pkgs/tools/misc/starry/default.nix
+++ b/pkgs/tools/misc/starry/default.nix
@@ -9,14 +9,14 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "starry";
-  version = "2.0.2";
+  version = "2.1.0";
 
   src = fetchCrate {
     inherit pname version;
-    hash = "sha256-/ZUmMLEqlpqu+Ja/3XjFJf+OFZJCz7rp5MrQBEjwsXs=";
+    hash = "sha256-XzvRujVBHxpT2lLyxU50xWdhe/HCHxFjGA4N8hvtFo8=";
   };
 
-  cargoHash = "sha256-L6s1LkWnjht2VLwq1GOFiIosnZjFN9tDSLpPtokmj9o=";
+  cargoHash = "sha256-a/b+nd0heJH9dJELY6G6f0MN2E7sKDpeQHPHbVh6upA=";
 
   nativeBuildInputs = [
     pkg-config
