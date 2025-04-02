From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iaito: 5.9.6 -> 5.9.9
Date: Wed, 02 Apr 2025 19:37:40 +0000
Message-ID: <395575.patch.ec2ed774c4f8@nixpkgs.nixlore.dev>
In-Reply-To: <395575@nixpkgs.nixlore.dev>
References: <395575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395575/commits/ec2ed774c4f8511fb1ff01131890de04b7bbceea
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/iaito/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/iaito/default.nix b/pkgs/tools/security/iaito/default.nix
index 1e96c46de2d6..6bb5cd1ddebb 100644
--- a/pkgs/tools/security/iaito/default.nix
+++ b/pkgs/tools/security/iaito/default.nix
@@ -14,13 +14,13 @@
 
 let
   pname = "iaito";
-  version = "5.9.6";
+  version = "5.9.9";
 
   main_src = fetchFromGitHub rec {
     owner = "radareorg";
     repo = pname;
-    rev = "refs/tags/${version}";
-    hash = "sha256-rkL7qH1BLXw3eXdCoVuan2C6k05pE5LOIOTbIEtfUbE=";
+    tag = version;
+    hash = "sha256-y8Mfd7BmnMFJ9mpGKVL3i4VRxrzJ1gXaSsUQIFB9Wd4=";
     name = repo;
   };
 
