From: "Yethal" <26117918+Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/shells/nushell/plugins/hcl.nix
Date: Mon, 09 Dec 2024 09:29:35 +0000
Message-ID: <363512.patch.807f32b33344@nixpkgs.nixlore.dev>
In-Reply-To: <363512@nixpkgs.nixlore.dev>
References: <363512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363512/commits/807f32b3334433d65179600efbafebab680cab66
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Perchun Pak <github@perchun.it>
---
 pkgs/shells/nushell/plugins/hcl.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/shells/nushell/plugins/hcl.nix b/pkgs/shells/nushell/plugins/hcl.nix
index 747ddc9ba411..4cf915a3d896 100644
--- a/pkgs/shells/nushell/plugins/hcl.nix
+++ b/pkgs/shells/nushell/plugins/hcl.nix
@@ -28,9 +28,7 @@ rustPlatform.buildRustPackage rec {
     CoreFoundation
   ];
 
-  passthru = {
-    updateScript = nix-update-script { };
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Nushell plugin for parsing Hashicorp Configuration Language files";
