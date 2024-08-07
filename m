From: "Ross Schulman" <ross@rbs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leptosfmt: 0.1.18 -> 0.1.30
Date: Wed, 07 Aug 2024 17:40:01 +0000
Message-ID: <333046.patch.555e526b33a0@nixpkgs.nixlore.dev>
In-Reply-To: <333046@nixpkgs.nixlore.dev>
References: <333046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333046/commits/555e526b33a076776bc37dad78057cbc94e8bb0e
X-GitHub-Login: rschulman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/leptosfmt/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/rust/leptosfmt/default.nix b/pkgs/development/tools/rust/leptosfmt/default.nix
index 0a6f53fa0533..ef5324d4ba37 100644
--- a/pkgs/development/tools/rust/leptosfmt/default.nix
+++ b/pkgs/development/tools/rust/leptosfmt/default.nix
@@ -5,16 +5,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "leptosfmt";
-  version = "0.1.18";
+  version = "0.1.30";
 
   src = fetchFromGitHub {
     owner = "bram209";
     repo = "leptosfmt";
-    rev = version;
-    hash = "sha256-bNfTZgcru7PJR/9AcaOmW0E8QwdiXcuP7MWXcDPXGso=";
+    rev = "85b06b9a8bb0616b6a03ba43517245c79e1dd4cf";
+    hash = "sha256-PiVPnni7W8SIhO6L9698RSMTD4VVTB+klLrqMzEtWWo=";
+    fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-NQYIq9Wc2mtUGeS3Iv2e0nfQkvcX6hOxZ6FHVcHD5cs=";
+  cargoHash = "sha256-zj81fXjDM648Y8mIb6QMmAh/ck9GGEypzuJIBWZ32r8=";
 
   meta = with lib; {
     description = "Formatter for the leptos view! macro";
