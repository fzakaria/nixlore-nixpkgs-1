From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fixup! sgx-sdk: 2.16 -> 2.22
Date: Fri, 15 Dec 2023 13:35:19 +0000
Message-ID: <274462.patch.54b1b97a6c3f@nixpkgs.nixlore.dev>
In-Reply-To: <274462@nixpkgs.nixlore.dev>
References: <274462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274462/commits/54b1b97a6c3f131ded6dde6628b06e07c2a329f8
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/sgx/sdk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/sgx/sdk/default.nix b/pkgs/os-specific/linux/sgx/sdk/default.nix
index 1073aa3b12dc..906a1b8c2775 100644
--- a/pkgs/os-specific/linux/sgx/sdk/default.nix
+++ b/pkgs/os-specific/linux/sgx/sdk/default.nix
@@ -27,7 +27,7 @@
 stdenv.mkDerivation rec {
   pname = "sgx-sdk";
   # Version as given in se_version.h
-  version = "2.22.100.3";
+  version = "2.12.100.3";
   # Version as used in the Git tag
   versionTag = "2.12";
 
