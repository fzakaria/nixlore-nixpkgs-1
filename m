From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parrot: 1.6.0-unstable-2024-02-28 -> 1.6.0
Date: Mon, 25 Mar 2024 05:15:40 +0000
Message-ID: <298846.patch.d5c58e03b3e7@nixpkgs.nixlore.dev>
In-Reply-To: <298846@nixpkgs.nixlore.dev>
References: <298846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298846/commits/d5c58e03b3e73447dea6aa1e9eb82312e71e3d44
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/parrot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/parrot/default.nix b/pkgs/applications/audio/parrot/default.nix
index 8520b9201555..d039e7cfa2d2 100644
--- a/pkgs/applications/audio/parrot/default.nix
+++ b/pkgs/applications/audio/parrot/default.nix
@@ -14,7 +14,7 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "parrot";
-  version = "1.6.0-unstable-2024-02-28";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "aquelemiguel";
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage {
     hash = "sha256-3YTXIKj1iqCB+tN7/0v1DAaMM6aJiSxBYHO98uK8KFo=";
   };
 
-  cargoHash = "sha256-3G7NwSZaiocjgfdtmJVWfMZOHCNhC08NgolPa9AvPfE=";
+  cargoHash = "sha256-1ZUcGjhP0nxOlxzA+Z1wgnVIusS09ZUgVZxZuGy063Q=";
 
   nativeBuildInputs = [ cmake makeBinaryWrapper pkg-config ];
 
