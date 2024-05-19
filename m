From: "Aleksana" <alexander.huang.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update package.nix
Date: Sun, 19 May 2024 12:58:02 +0000
Message-ID: <312885.patch.ce7af5f4b48f@nixpkgs.nixlore.dev>
In-Reply-To: <312885@nixpkgs.nixlore.dev>
References: <312885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312885/commits/ce7af5f4b48fdadd9815892124ff53f773ecc6d3
X-GitHub-Login: kvendingoldo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tenv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/tenv/package.nix b/pkgs/by-name/te/tenv/package.nix
index 629e8481631b..e85bf9b94c4b 100644
--- a/pkgs/by-name/te/tenv/package.nix
+++ b/pkgs/by-name/te/tenv/package.nix
@@ -38,7 +38,7 @@ buildGoModule rec {
 
   meta = {
     changelog = "https://github.com/tofuutils/tenv/releases/tag/v${version}";
-    description = "OpenTofu, Terraform, Terragrunt and Atmos version manager written in Go.";
+    description = "OpenTofu, Terraform, Terragrunt and Atmos version manager written in Go";
     homepage = "https://tofuutils.github.io/tenv";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ rmgpinto nmishin kvendingoldo ];
