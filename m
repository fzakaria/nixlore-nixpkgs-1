From: "Robert Medeiros" <robert@crimeminister.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iroh: 0.26.0 -> 0.27.0
Date: Tue, 22 Oct 2024 04:02:21 +0000
Message-ID: <350399.patch.3655051e8355@nixpkgs.nixlore.dev>
In-Reply-To: <350399@nixpkgs.nixlore.dev>
References: <350399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350399/commits/3655051e83557db1311d9a3219cf34b99830b5f5
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/iroh/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/iroh/default.nix b/pkgs/applications/networking/iroh/default.nix
index 9cc23fa2563d..104f928bd8b7 100644
--- a/pkgs/applications/networking/iroh/default.nix
+++ b/pkgs/applications/networking/iroh/default.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "iroh";
-  version = "0.26.0";
+  version = "0.27.0";
 
   src = fetchFromGitHub {
     owner = "n0-computer";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-MQJQsM1nH6p91JWPR75iAvNox8eem4ZnM6n5DUxFzlE=";
+    hash = "sha256-rzU9shZzbwcaKrJnhp2Hk6taOTm3F+m0nXlV7vfT5I0=";
   };
 
-  cargoHash = "sha256-24sBTXE+2CeiietuSL3UNbsjkE25gnYkQtc62RgD6eM=";
+  cargoHash = "sha256-zv2xmXiqBLHIuuZKkN/7he8U6Y2SYxYgbqRdLzpzmFU=";
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin (
     with darwin.apple_sdk.frameworks; [
