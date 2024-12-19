From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] secrets-extractor: 1.0.1 -> 1.0.2
Date: Thu, 19 Dec 2024 15:16:27 +0000
Message-ID: <366570.patch.e555133a2396@nixpkgs.nixlore.dev>
In-Reply-To: <366570@nixpkgs.nixlore.dev>
References: <366570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366570/commits/e555133a23969b09580f49682f459a153ed9785e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/secrets-extractor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/secrets-extractor/package.nix b/pkgs/by-name/se/secrets-extractor/package.nix
index 338df990aadb..4a6f8d6ecc76 100644
--- a/pkgs/by-name/se/secrets-extractor/package.nix
+++ b/pkgs/by-name/se/secrets-extractor/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "secrets-extractor";
-  version = "1.0.1";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "Xenios91";
     repo = "Secrets-Extractor";
     rev = "v${version}";
-    hash = "sha256-cwEG0cXlyhrUSQAuZ/5KVqJtez13GvZghabsooXCM/U=";
+    hash = "sha256-xtxhatxNK9bRnT1R/5BJkTcubO58sg5ssrziLYvw6mQ=";
   };
 
-  vendorHash = "sha256-KhAaBNSpFu7LAWiHCWD1OssexW9N96ArDb7Oo1AaiWI=";
+  vendorHash = "sha256-1NfeFw8v6F00CZe8a3qdk/TrUBNi2wr9PvwIsZzkDSk=";
 
   buildInputs = [
     libpcap
