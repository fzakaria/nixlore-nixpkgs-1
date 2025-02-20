From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] openvscode-server: 1.98.2 -> 1.99.3
Date: Thu, 20 Feb 2025 13:08:49 +0000
Message-ID: <383648.patch.9fd731383c63@nixpkgs.nixlore.dev>
In-Reply-To: <383648@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648/commits/9fd731383c639aa0793796c484c401a0738ad14a
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/openvscode-server/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/openvscode-server/default.nix b/pkgs/servers/openvscode-server/default.nix
index 820af396c3a1..f2ee8dc889ed 100644
--- a/pkgs/servers/openvscode-server/default.nix
+++ b/pkgs/servers/openvscode-server/default.nix
@@ -35,13 +35,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvscode-server";
-  version = "1.98.2";
+  version = "1.99.3";
 
   src = fetchFromGitHub {
     owner = "gitpod-io";
     repo = "openvscode-server";
     rev = "openvscode-server-v${finalAttrs.version}";
-    hash = "sha256-0fPLiu7XFp01fdag4boIcd2ZrpOg7c7LwNLrWXzEBn4=";
+    hash = "sha256-nA+StCJgutWjD7vgCCcj9B91QSF7dEHnlNtj7zgJRwI=";
   };
 
   ## fetchNpmDeps doesn't correctly process git dependencies
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
         inherit (finalAttrs) src nativeBuildInputs;
         outputHashMode = "recursive";
         outputHashAlgo = "sha256";
-        outputHash = "sha256-P42Mue0mEWtUYk72SiKjHGgy+nxFhbz0ajazYW4ELcc=";
+        outputHash = "sha256-nNr5vizZ8UwE0B08hDvLBLZYAfCA/5eSTOrqunfA574=";
       }
       ''
         runPhase unpackPhase
