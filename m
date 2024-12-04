From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim-node-client: minor fixes
Date: Wed, 04 Dec 2024 23:26:24 +0000
Message-ID: <361905.patch.f3be6634ab1c@nixpkgs.nixlore.dev>
In-Reply-To: <361905@nixpkgs.nixlore.dev>
References: <361905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361905/commits/f3be6634ab1c932a2e96f3aa667102b769bc812e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neovim-node-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/neovim-node-client/package.nix b/pkgs/by-name/ne/neovim-node-client/package.nix
index 871c4c5b601a..6f31a82328bd 100644
--- a/pkgs/by-name/ne/neovim-node-client/package.nix
+++ b/pkgs/by-name/ne/neovim-node-client/package.nix
@@ -12,7 +12,7 @@ buildNpmPackage rec {
   src = fetchFromGitHub {
     owner = "neovim";
     repo = "node-client";
-    rev = "02a5fdef8e3ec2812d295981db38dbccf82e0728";
+    rev = "refs/tags/v${version}";
     hash = "sha256-0vPw2hCGUDepSpF1gp/lI71EgwGsCSnw7ePP7ElHsTQ=";
   };
 
@@ -29,7 +29,7 @@ buildNpmPackage rec {
   '';
 
   meta = {
-    mainProgram = "node-client";
+    mainProgram = "neovim-node-host";
     description = "Nvim msgpack API client and remote plugin provider";
     homepage = "https://github.com/neovim/node-client";
     changelog = "https://github.com/neovim/node-client/releases/tag/v${version}";
