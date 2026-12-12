From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbaoPlugins.secrets-oauthapp: 3.4.1 -> 3.4.2
Date: Sat, 12 Dec 2026 18:17:30 +0000
Message-ID: <601453.patch.8598d562a3bd@nixpkgs.nixlore.dev>
In-Reply-To: <601453@nixpkgs.nixlore.dev>
References: <601453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601453/commits/8598d562a3bda51807855b81540c370af8b69efb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/op/openbao/plugins/secrets-oauthapp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openbao/plugins/secrets-oauthapp/package.nix b/pkgs/by-name/op/openbao/plugins/secrets-oauthapp/package.nix
index 1347ef4d7e95..68b1de2c48ff 100644
--- a/pkgs/by-name/op/openbao/plugins/secrets-oauthapp/package.nix
+++ b/pkgs/by-name/op/openbao/plugins/secrets-oauthapp/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "openbao-plugin-secrets-oauthapp";
-  version = "3.4.1";
+  version = "3.4.2";
 
   src = fetchFromGitHub {
     owner = "openbao";
     repo = "openbao-plugin-secrets-oauthapp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/ww6SpHxPWiChbiU1J7b8pd3pxSCUplj7ncju6Dg1ow=";
+    hash = "sha256-qzlxsEtbUQNOqA7yBsPunTACtPVb0yu2mr9hlT6jxc4=";
   };
 
-  vendorHash = "sha256-NpB/ZlXDZ9TRKIK5m5o2QMrjduvR9n2CFc3DKndcNoU=";
+  vendorHash = "sha256-O/0kHlcMtBxk+QgVEW/WUGgfp0Vz3haOnoxSGH9fD0A=";
 
   subPackages = [ "cmd/openbao-plugin-secrets-oauthapp" ];
 
