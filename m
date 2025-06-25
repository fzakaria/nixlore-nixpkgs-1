From: "Yethal" <26117918+Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nushell: 0.104.0 -> 0.104.1
Date: Wed, 25 Jun 2025 14:50:13 +0000
Message-ID: <419902.patch.5319f1b29da2@nixpkgs.nixlore.dev>
In-Reply-To: <419902@nixpkgs.nixlore.dev>
References: <419902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419902/commits/5319f1b29da2bf8947b0fe25509c40164a5295a5
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 15719ef295ab97b10e6a3873e645c26ff41209ee)
---
 pkgs/shells/nushell/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
index 9f1f90feb462..8c3d3ef2b748 100644
--- a/pkgs/shells/nushell/default.nix
+++ b/pkgs/shells/nushell/default.nix
@@ -20,7 +20,7 @@
 }:
 
 let
-  version = "0.104.0";
+  version = "0.104.1";
 in
 
 rustPlatform.buildRustPackage {
@@ -31,11 +31,11 @@ rustPlatform.buildRustPackage {
     owner = "nushell";
     repo = "nushell";
     tag = version;
-    hash = "sha256-F4nHCOpbcvmdXDX5KJc9MS3hIIrtMlZR8IjDU7Us/xs=";
+    hash = "sha256-ibQBwcoWzxl7t5q0KpiCiEmAasJJjBg2LMGf28y3sCk=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-zem4HgxO0DD22Bxvs9KN3Zb5E991svV5qcw7MfDUOq4=";
+  cargoHash = "sha256-8HxLX94i86F9vsnlZFgvVdTCkponlEA51WXCT3zlc2w=";
 
   nativeBuildInputs =
     [ pkg-config ]
