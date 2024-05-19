From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kyua: 0.13-unstable-2024-01-22 -> 0.13
Date: Sun, 19 May 2024 02:11:19 +0000
Message-ID: <312779.patch.0706ff4eea9b@nixpkgs.nixlore.dev>
In-Reply-To: <312779@nixpkgs.nixlore.dev>
References: <312779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312779/commits/0706ff4eea9b710cba02a5eb616aa6522bb3453e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ky/kyua/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ky/kyua/package.nix b/pkgs/by-name/ky/kyua/package.nix
index 6209c2048037..97eff414d17f 100644
--- a/pkgs/by-name/ky/kyua/package.nix
+++ b/pkgs/by-name/ky/kyua/package.nix
@@ -18,13 +18,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "kyua";
-  version = "0.13-unstable-2024-01-22"; # Match the commit used in FreeBSD’s port.
+  version = "0.13"; # Match the commit used in FreeBSD’s port.
 
   src = fetchFromGitHub {
     owner = "freebsd";
     repo = "kyua";
     rev = "c85354e09ad93a902c9e8a701c042c045ec2a5b7";
-    hash = "sha256-fZ0WFgOTj8Gw8IT5O8DnuaNyZscKpg6B94m+l5UoZGc";
+    hash = "sha256-fZ0WFgOTj8Gw8IT5O8DnuaNyZscKpg6B94m+l5UoZGc=";
   };
 
   setupHooks = ./kyua-check-hook.sh;
