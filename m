From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vault: 1.13.3 -> 1.13.7
Date: Wed, 22 Nov 2023 23:34:53 +0000
Message-ID: <269337.patch.ee42a4f70f39@nixpkgs.nixlore.dev>
In-Reply-To: <269337@nixpkgs.nixlore.dev>
References: <269337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269337/commits/ee42a4f70f391fb782840a899d72d63729e28fa6
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

addressing CVE-2023-4680
---
 pkgs/tools/security/vault/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/vault/default.nix b/pkgs/tools/security/vault/default.nix
index 8d50e8c029bc..1c0d532888ac 100644
--- a/pkgs/tools/security/vault/default.nix
+++ b/pkgs/tools/security/vault/default.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "vault";
-  version = "1.13.3";
+  version = "1.13.7";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "vault";
     rev = "v${version}";
-    sha256 = "sha256-/AqUsjZArL4KjAzSkb1sM/xhKCIlg+2uvkV0TVwI1Q4=";
+    sha256 = "sha256-ndH9b1glpWLyy1c9ThUpj9FR84cx35zRrzrwOMPG+Z0=";
   };
 
-  vendorHash = "sha256-Wt5VahshNI/etzQQdcKgD/TBuD4NMi5eVPMHiJYfScY=";
+  vendorHash = "sha256-kDJlGqETmo2T22AikQiaFUqqR3383t3Pz/cO79lob9g=";
 
   subPackages = [ "." ];
 
