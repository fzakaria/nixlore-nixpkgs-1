From: "John Napoli" <jnapoli@itsporkroll.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mullvad-vpn: 2024.1 -> 2024.3
Date: Thu, 09 May 2024 22:06:38 +0000
Message-ID: <310441.patch.063e7c664794@nixpkgs.nixlore.dev>
In-Reply-To: <310441@nixpkgs.nixlore.dev>
References: <310441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310441/commits/063e7c6647947252ec352978f3ccdef0fa481672
X-GitHub-Login: DogeRam1500
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mullvad-vpn/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/networking/mullvad-vpn/default.nix b/pkgs/applications/networking/mullvad-vpn/default.nix
index 6c3f30266e14..8ea081575441 100644
--- a/pkgs/applications/networking/mullvad-vpn/default.nix
+++ b/pkgs/applications/networking/mullvad-vpn/default.nix
@@ -64,7 +64,11 @@ let
     systemd
   ];
 
+<<<<<<< HEAD
   version = "2024.1";
+=======
+  version = "2024.3";
+>>>>>>> 5c584ea4b0ee (mullvad-vpn: 2024.1 -> 2024.3)
 
   selectSystem = attrs: attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
@@ -74,8 +78,13 @@ let
   };
 
   hash = selectSystem {
+<<<<<<< HEAD
     x86_64-linux = "sha256-io6ROUHoSBij1ah6yi1Gbni6yWVVoYZKUd7BR+GXKLg=";
     aarch64-linux = "sha256-bzKTASfqjmjyKZecr8MGaChd6g48aQhfpuc+gUqwoPI=";
+=======
+    x86_64-linux = "sha256-LfuLBYGHlVEcVpHSdRSAEf9D7QChRd/fhx8EoCBZbSc=";
+    aarch64-linux = "sha256-7uUgewZ9KVLyMUax6u0R6ZN1YS3L4c43meVqJQD77lA=";
+>>>>>>> 5c584ea4b0ee (mullvad-vpn: 2024.1 -> 2024.3)
   };
 in
 
