From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nomad: change default version
Date: Wed, 12 Feb 2025 02:27:46 +0000
Message-ID: <381334.patch.26b4bfc2dcd7@nixpkgs.nixlore.dev>
In-Reply-To: <381334@nixpkgs.nixlore.dev>
References: <381334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381334/commits/26b4bfc2dcd70c5591815f1aacd09a8e8a9c3bf2
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/nomad/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/nomad/default.nix b/pkgs/applications/networking/cluster/nomad/default.nix
index 370a5d20bdb7..55a98cdfd0de 100644
--- a/pkgs/applications/networking/cluster/nomad/default.nix
+++ b/pkgs/applications/networking/cluster/nomad/default.nix
@@ -82,7 +82,7 @@ rec {
   # Upstream partially documents used Go versions here
   # https://github.com/hashicorp/nomad/blob/master/contributing/golang.md
 
-  nomad = nomad_1_8;
+  nomad = nomad_1_9;
 
   nomad_1_7 = generic {
     buildGoModule = buildGo122Module;
