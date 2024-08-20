From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xsos: 0.7.19 -> 0.7.33
Date: Tue, 20 Aug 2024 16:42:47 +0000
Message-ID: <336104.patch.687524806bd9@nixpkgs.nixlore.dev>
In-Reply-To: <336104@nixpkgs.nixlore.dev>
References: <336104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336104/commits/687524806bd921549dfd9474523b8308ee016e2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/xsos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/xsos/default.nix b/pkgs/os-specific/linux/xsos/default.nix
index 8d2dd747ffb6..6681c375d966 100644
--- a/pkgs/os-specific/linux/xsos/default.nix
+++ b/pkgs/os-specific/linux/xsos/default.nix
@@ -24,13 +24,13 @@ in
 
 stdenv.mkDerivation rec {
   pname = "xsos";
-  version = "0.7.19";
+  version = "0.7.33";
 
   src = fetchFromGitHub {
     owner = "ryran";
     repo = "xsos";
     rev = "v${version}";
-    sha256 = "11cc8z3pz4gl0mwl2fc701mn4cgx50fybygx0rvs9bhvb0jnphay";
+    sha256 = "sha256-VEOY422/+4veMlN9HOtPB/THDiFLNnRfbUJpKjc/cqE=";
   };
 
   nativeBuildInputs = [ makeWrapper installShellFiles ];
