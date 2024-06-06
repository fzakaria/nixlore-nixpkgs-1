From: "Mateusz Wykurz" <wykurz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rcp: 0.9.0 -> 0.10.0
Date: Thu, 06 Jun 2024 04:59:43 +0000
Message-ID: <317644.patch.7712b3e61691@nixpkgs.nixlore.dev>
In-Reply-To: <317644@nixpkgs.nixlore.dev>
References: <317644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317644/commits/7712b3e6169163a1b49c737eed64d53355d04a9b
X-GitHub-Login: wykurz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rc/rcp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rc/rcp/package.nix b/pkgs/by-name/rc/rcp/package.nix
index d48b399c48ca..6bba80f9a505 100644
--- a/pkgs/by-name/rc/rcp/package.nix
+++ b/pkgs/by-name/rc/rcp/package.nix
@@ -7,20 +7,20 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rcp";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "wykurz";
     repo = "rcp";
     rev = "v${version}";
-    hash = "sha256-e6m3E1R7o4X9cPEy/ayUIsK0xhRaVsAFDAwObJrDJPA=";
+    hash = "sha256-QX/TguOiCMcLYda/s1Zx5acX/d0fZ+cekHq/lrxtv6A=";
   };
 
   buildInputs = lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
     IOKit
   ]);
 
-  cargoHash = "sha256-croFSe37yQa9LijaNxKHrZlcJdExz9SweOoG21PPn9E=";
+  cargoHash = "sha256-iq/BJdqf26kNrcMRuhf+yFKkicLnEN/6T9k+TJWmY8Q=";
 
   RUSTFLAGS = "--cfg tokio_unstable";
 
