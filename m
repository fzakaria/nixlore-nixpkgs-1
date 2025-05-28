From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polarity: latest-unstable-2025-05-14 -> latest-unstable-2025-05-19
Date: Wed, 28 May 2025 05:36:13 +0000
Message-ID: <411643.patch.20b87a2b1459@nixpkgs.nixlore.dev>
In-Reply-To: <411643@nixpkgs.nixlore.dev>
References: <411643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411643/commits/20b87a2b145996abee2a8a40c60a5f8ab7c2f08e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polarity/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/polarity/package.nix b/pkgs/by-name/po/polarity/package.nix
index 0e3d35aae305..3d65af77c032 100644
--- a/pkgs/by-name/po/polarity/package.nix
+++ b/pkgs/by-name/po/polarity/package.nix
@@ -7,13 +7,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "polarity";
-  version = "latest-unstable-2025-05-14";
+  version = "latest-unstable-2025-05-19";
 
   src = fetchFromGitHub {
     owner = "polarity-lang";
     repo = "polarity";
-    rev = "6c0370011b827886e87b7afec644788a1a54f6f7";
-    hash = "sha256-RKuL0gn734eqNQHIsSA0kLF1qUNtyEUpYf8Zv359GAs=";
+    rev = "b715e6529210242d79f304d34170eba8473174b2";
+    hash = "sha256-/yq6fqjkZoEw4MhsOWlRdQciA/Wqds9TgCczcVQV8Rw=";
   };
 
   useFetchCargoVendor = true;
