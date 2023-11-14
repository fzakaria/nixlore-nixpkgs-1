From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] zellij: 0.37.2 -> 0.38.0
Date: Tue, 14 Nov 2023 08:34:19 +0000
Message-ID: <267401.patch.959474c942ca@nixpkgs.nixlore.dev>
In-Reply-To: <267401@nixpkgs.nixlore.dev>
References: <267401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267401/commits/959474c942ca8b0236e3c3b5717d9e7eedfeb19b
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zellij-org/zellij/releases/tag/v0.38.0
(cherry picked from commit 4bb3ee6bc6c089fc3eb9f585e4c0c8a765065bed)
---
 pkgs/tools/misc/zellij/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/zellij/default.nix b/pkgs/tools/misc/zellij/default.nix
index 6456dfb804de..18390f656b29 100644
--- a/pkgs/tools/misc/zellij/default.nix
+++ b/pkgs/tools/misc/zellij/default.nix
@@ -15,16 +15,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "zellij";
-  version = "0.37.2";
+  version = "0.38.0";
 
   src = fetchFromGitHub {
     owner = "zellij-org";
     repo = "zellij";
     rev = "v${version}";
-    sha256 = "sha256-YceH3qW0B+h7UvI84PIlfwJXWi4jyxSXIYDsZFrpc1c=";
+    hash = "sha256-+i4lY2VB/g6/dwN4dDwsiI+3R299ssBY90fpnvkVrXU=";
   };
 
-  cargoSha256 = "sha256-uD8z8oQ/z2zk5/MSohgcg5N5984hJhKyPz8dQQUnWL8=";
+  cargoHash = "sha256-m6qjzq9eWVNdG2N5g9uCa0EEKgZYqd9xSnPloIQSPgE=";
 
   nativeBuildInputs = [
     mandown
