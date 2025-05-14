From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongosh: 2.5.1 -> @mongosh/types@3.7.0
Date: Wed, 14 May 2025 19:04:24 +0000
Message-ID: <407121.patch.ec659d825a05@nixpkgs.nixlore.dev>
In-Reply-To: <407121@nixpkgs.nixlore.dev>
References: <407121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407121/commits/ec659d825a05ab2fc859f85b4764d38eb72256ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongosh/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/mongosh/package.nix b/pkgs/by-name/mo/mongosh/package.nix
index e091666233c0..63d6d163ea9c 100644
--- a/pkgs/by-name/mo/mongosh/package.nix
+++ b/pkgs/by-name/mo/mongosh/package.nix
@@ -11,7 +11,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "mongosh";
-  version = "2.5.1";
+  version = "@mongosh/types@3.7.0";
 
   src = fetchFromGitHub {
     owner = "mongodb-js";
