From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opener: 0.1.5 -> 0.1.6
Date: Fri, 28 Mar 2025 01:41:57 +0000
Message-ID: <393882.patch.ec7edc995161@nixpkgs.nixlore.dev>
In-Reply-To: <393882@nixpkgs.nixlore.dev>
References: <393882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393882/commits/ec7edc995161441eccffbc0a0a9f504ea3b0cff6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opener/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opener/package.nix b/pkgs/by-name/op/opener/package.nix
index bc51a1e6062f..e4e2c15d387e 100644
--- a/pkgs/by-name/op/opener/package.nix
+++ b/pkgs/by-name/op/opener/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "opener";
-  version = "0.1.5";
+  version = "0.1.6";
 
   src = fetchFromGitHub {
     owner = "superbrothers";
     repo = "opener";
     tag = "v${version}";
-    hash = "sha256-pp2jn4J6gYyZky5rVBaai9sVVqvPgM+fGryseM58WEI=";
+    hash = "sha256-rYeQ45skFXWxdxMj0dye8IBEYcQCRqdt9nLVXF36od8=";
   };
 
-  vendorHash = "sha256-xwMRWEwrG12QevVVTMC9OTdjIBoxR1AHkoa6OErPpF4=";
+  vendorHash = "sha256-lju+QlWxUb11UV9NvXSgQ+ZG37WhyZVahJTM5voDEfw=";
 
   postPatch = ''
     substituteInPlace opener.go \
