From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vault: 1.13.7 -> 1.13.12
Date: Wed, 13 Dec 2023 21:13:24 +0000
Message-ID: <274071.patch.783afa9f8c11@nixpkgs.nixlore.dev>
In-Reply-To: <274071@nixpkgs.nixlore.dev>
References: <274071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274071/commits/783afa9f8c11b916657b5116da2fd0709b6307ae
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2023-6337, CVE-2023-5954, CVE-2023-5954 and CVE-2023-3775.

https://github.com/hashicorp/vault/releases/tag/v1.13.12
https://github.com/hashicorp/vault/releases/tag/v1.13.11
https://github.com/hashicorp/vault/releases/tag/v1.13.10
https://github.com/hashicorp/vault/releases/tag/v1.13.9
https://github.com/hashicorp/vault/releases/tag/v1.13.8
---
 pkgs/tools/security/vault/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/vault/default.nix b/pkgs/tools/security/vault/default.nix
index 1c0d532888ac..39917401c50f 100644
--- a/pkgs/tools/security/vault/default.nix
+++ b/pkgs/tools/security/vault/default.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "vault";
-  version = "1.13.7";
+  version = "1.13.12";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "vault";
     rev = "v${version}";
-    sha256 = "sha256-ndH9b1glpWLyy1c9ThUpj9FR84cx35zRrzrwOMPG+Z0=";
+    hash = "sha256-lkCaf5HmEhRL+rYZrxPRkqEagyKKFnRZu+pWGat5gx8=";
   };
 
-  vendorHash = "sha256-kDJlGqETmo2T22AikQiaFUqqR3383t3Pz/cO79lob9g=";
+  vendorHash = "sha256-ksLEvl7pmGTc0mnzRXv5facgYqRicmFHyq5hp7zX9n4=";
 
   subPackages = [ "." ];
 
