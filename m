From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marktext: fix version string downgrade by r-ryantm in 10cbb0b
Date: Wed, 07 May 2025 22:44:08 +0000
Message-ID: <405082.patch.bbe29d089dc9@nixpkgs.nixlore.dev>
In-Reply-To: <405082@nixpkgs.nixlore.dev>
References: <405082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405082/commits/bbe29d089dc928847583874227cd8a012418999f
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/marktext/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/marktext/package.nix b/pkgs/by-name/ma/marktext/package.nix
index 1a095a3520eb..6f4dcac1317c 100644
--- a/pkgs/by-name/ma/marktext/package.nix
+++ b/pkgs/by-name/ma/marktext/package.nix
@@ -23,7 +23,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "marktext";
-  version = "0.17.0-unstable-2024-06-10";
+  version = "0.17.1-unstable-2024-06-10";
 
   src = fetchFromGitHub {
     owner = "marktext";
