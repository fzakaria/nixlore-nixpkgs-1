From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/35] cosmic-greeter: 1.11.0 -> 1.12.0
Date: Wed, 09 Dec 2026 11:20:28 +0000
Message-ID: <599787.patch.b1dbfae1ac2d@nixpkgs.nixlore.dev>
In-Reply-To: <599787@nixpkgs.nixlore.dev>
References: <599787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599787/commits/b1dbfae1ac2df5663190ce01133901c29ee962f1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209112028.mD98UbxdfeQTLe52nxIzCeO5xTge4LWWPB3Nb8ZCHJg@z>

Diff: https://github.com/pop-os/cosmic-greeter/compare/epoch-1.11.0...epoch-1.12.0
(cherry picked from commit aa91960e723ffd9c0a0b2b1c60129b2cc59f0155)
---
 pkgs/by-name/co/cosmic-greeter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-greeter/package.nix b/pkgs/by-name/co/cosmic-greeter/package.nix
index a0e2df89af32..cb6c4687ed5c 100644
--- a/pkgs/by-name/co/cosmic-greeter/package.nix
+++ b/pkgs/by-name/co/cosmic-greeter/package.nix
@@ -24,14 +24,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-greeter";
-  version = "1.11.0";
+  version = "1.12.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-greeter";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-y6FgP3hvLtx0c0m9w3M4zlJGXFlq4yarCVxYUZTy7Jg=";
+    hash = "sha256-xbC1uF+9wRqvRAo/Lp6T/iESSJqdf9Lj+kf6o7pjTfk=";
   };
 
   postPatch = ''
@@ -39,7 +39,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     substituteInPlace src/greeter.rs --replace-fail '/usr/bin/orca' '${lib.getExe orca}'
   '';
 
-  cargoHash = "sha256-SolJzpwXhtziALioyBJt6lhLpiwLN2VnepYCSPxvYyQ=";
+  cargoHash = "sha256-RfoquhT9w2OVXDoThf8roImKZ0Sa7rurtEECCRWdZSA=";
 
   buildNoDefaultFeatures = true;
 
