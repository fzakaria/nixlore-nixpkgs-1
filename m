From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bedops: 2.4.41 -> 2.4.42
Date: Fri, 11 Apr 2025 00:42:24 +0000
Message-ID: <397841.patch.7b48a3cfe3e3@nixpkgs.nixlore.dev>
In-Reply-To: <397841@nixpkgs.nixlore.dev>
References: <397841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397841/commits/7b48a3cfe3e3300b46105556dbd482e3a93c3c58
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bedops/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/bedops/package.nix b/pkgs/by-name/be/bedops/package.nix
index 70e8a99a7d7a..2907ed497d9e 100644
--- a/pkgs/by-name/be/bedops/package.nix
+++ b/pkgs/by-name/be/bedops/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "bedops";
-  version = "2.4.41";
+  version = "2.4.42";
 
   src = fetchFromGitHub {
     owner = "bedops";
     repo = "bedops";
     rev = "v${version}";
-    sha256 = "sha256-VJBoi1+tHA4oOVOsClUfimB+mOV5ZSQsDcDq3vAZwBA=";
+    sha256 = "sha256-IF2MWGpdnP8PKwLRboe5bxu8N+gV4qZ82BemJE/JCU0=";
   };
 
   buildInputs = [
