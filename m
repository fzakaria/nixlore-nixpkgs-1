From: "kvendingoldo" <kvendingoldo@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/by-name/te/tenv/package.nix
Date: Sun, 19 May 2024 12:58:01 +0000
Message-ID: <312885.patch.1f0a39744d3c@nixpkgs.nixlore.dev>
In-Reply-To: <312885@nixpkgs.nixlore.dev>
References: <312885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312885/commits/1f0a39744d3cdd0bcb6ed8980a6d4068c561ec31
X-GitHub-Login: kvendingoldo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/te/tenv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/tenv/package.nix b/pkgs/by-name/te/tenv/package.nix
index 6c8882d550e9..629e8481631b 100644
--- a/pkgs/by-name/te/tenv/package.nix
+++ b/pkgs/by-name/te/tenv/package.nix
@@ -39,7 +39,7 @@ buildGoModule rec {
   meta = {
     changelog = "https://github.com/tofuutils/tenv/releases/tag/v${version}";
     description = "OpenTofu, Terraform, Terragrunt and Atmos version manager written in Go.";
-    homepage = "https://github.com/tofuutils/tenv";
+    homepage = "https://tofuutils.github.io/tenv";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ rmgpinto nmishin kvendingoldo ];
   };
