From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limesctl: 3.3.2 -> 3.4.0
Date: Thu, 31 Oct 2024 14:17:07 +0000
Message-ID: <352612.patch.e9329d8fa434@nixpkgs.nixlore.dev>
In-Reply-To: <352612@nixpkgs.nixlore.dev>
References: <352612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352612/commits/e9329d8fa434c635d6a90443d86e495074d4adef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/limesctl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/limesctl/default.nix b/pkgs/applications/misc/limesctl/default.nix
index 00323a259db2..f18c015577e9 100644
--- a/pkgs/applications/misc/limesctl/default.nix
+++ b/pkgs/applications/misc/limesctl/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "limesctl";
-  version = "3.3.2";
+  version = "3.4.0";
 
   src = fetchFromGitHub {
     owner = "sapcc";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-UYQe2C50tB1uc5ij8oh+RBaFg9UYWwPmJ77LCJ11Ml4=";
+    hash = "sha256-iWj/mielX4FbR+yjUykHj4zbTA6Is7NfEbbtqXV/obk=";
   };
 
   vendorHash = null;
