From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openresolv: 3.13.2 -> 3.14.1
Date: Wed, 26 Mar 2025 17:53:55 +0000
Message-ID: <393438.patch.9cda34d115f8@nixpkgs.nixlore.dev>
In-Reply-To: <393438@nixpkgs.nixlore.dev>
References: <393438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393438/commits/9cda34d115f8abe4be188611bc7fe216e0d9c57f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openresolv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openresolv/package.nix b/pkgs/by-name/op/openresolv/package.nix
index f1bbd9640491..134d3c96f8e6 100644
--- a/pkgs/by-name/op/openresolv/package.nix
+++ b/pkgs/by-name/op/openresolv/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "openresolv";
-  version = "3.13.2";
+  version = "3.14.1";
 
   src = fetchFromGitHub {
     owner = "NetworkConfiguration";
     repo = "openresolv";
     rev = "v${version}";
-    sha256 = "sha256-rpfzAIzuiO+QTFhN+tHND+OQOyX/GUPvLLX3CSSwqA4=";
+    sha256 = "sha256-cz3hNfv5t/crxTrJLP0lUtyP2oFR2tZINfIV62p4Rzo=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
