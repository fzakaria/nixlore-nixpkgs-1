From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixdoc: 3.0.2 -> 3.0.4
Date: Sun, 21 Apr 2024 15:18:01 +0000
Message-ID: <305768.patch.7418473c424d@nixpkgs.nixlore.dev>
In-Reply-To: <305768@nixpkgs.nixlore.dev>
References: <305768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305768/commits/7418473c424dfa3011e1bfd45ea62b0740bb698e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nixdoc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/nix/nixdoc/default.nix b/pkgs/tools/nix/nixdoc/default.nix
index 54d0c1be4ce6..0d1852e63e95 100644
--- a/pkgs/tools/nix/nixdoc/default.nix
+++ b/pkgs/tools/nix/nixdoc/default.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "nixdoc";
-  version = "3.0.2";
+  version = "3.0.4";
 
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = "nixdoc";
     rev = "v${version}";
-    sha256 = "sha256-V3MAvbdYk3DL064UYcJE9HmwfQBwpMxVXWiAKX6honA=";
+    sha256 = "sha256-HnU1zDXpJxtz+Cv9VwrvwLc86AMoQWu/ypSsuHbiHlA=";
   };
 
-  cargoHash = "sha256-RFxTjLiJCEc42Mb8rcayOFHkYk2GfpgsO3+hAaRwHgs=";
+  cargoHash = "sha256-HF/oqw4naxskq9REMFq/bmFVUgkVcuYr5A6yIkFd2qQ=";
 
   buildInputs = lib.optionals stdenv.isDarwin [ darwin.Security ];
 
