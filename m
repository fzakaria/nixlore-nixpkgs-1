From: "Alexander Olzem" <olzemal@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bump version to 0.48.1
Date: Thu, 23 Jan 2025 16:15:49 +0000
Message-ID: <376168.patch.ce9d4cdb391f@nixpkgs.nixlore.dev>
In-Reply-To: <376168@nixpkgs.nixlore.dev>
References: <376168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376168/commits/ce9d4cdb391f4e8d2ebafc116f3c452ccaa3208b
X-GitHub-Login: olzemal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zarf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
index 048ccd1584ed..81d38c84a14f 100644
--- a/pkgs/by-name/za/zarf/package.nix
+++ b/pkgs/by-name/za/zarf/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule rec {
   pname = "zarf";
-  version = "0.48.0";
+  version = "0.48.1";
 
   src = fetchFromGitHub {
     owner = "zarf-dev";
