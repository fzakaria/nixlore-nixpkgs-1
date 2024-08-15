From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sozu: 1.0.4 -> 1.0.3
Date: Thu, 15 Aug 2024 13:32:35 +0000
Message-ID: <334862.patch.948993bc4c9d@nixpkgs.nixlore.dev>
In-Reply-To: <334862@nixpkgs.nixlore.dev>
References: <334862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334862/commits/948993bc4c9d4684f49cd89d4692b3a5f1c5049d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sozu/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sozu/default.nix b/pkgs/servers/sozu/default.nix
index f0467f7f9c27..a43f0140e9dd 100644
--- a/pkgs/servers/sozu/default.nix
+++ b/pkgs/servers/sozu/default.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "sozu";
-  version = "1.0.4";
+  version = "1.0.3";
 
   src = fetchFromGitHub {
     owner = "sozu-proxy";
     repo = pname;
     rev = version;
-    hash = "sha256-FiCKRYIbgxSXbnSv1nauCryUA2PB5uVUK1mhtxJECAA=";
+    hash = "sha256-smjKcT/aTmvLKtB/LwjerOI2sP69oz1vcRva3tytUv8=";
   };
 
-  cargoHash = "sha256-iP5lElqfO4btllVAel5010bgSRQFO/pxyfrj4PFAnJc=";
+  cargoHash = "sha256-A1VNWm7mdmW+lx7D2KOT2vCCpyVx6wmWK0Z1us1+pO8=";
 
   nativeBuildInputs = [ protobuf ];
 
