From: "James Walker" <walkah@walkah.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iroh: 0.7.0 -> 0.9.0
Date: Fri, 20 Oct 2023 21:29:00 +0000
Message-ID: <262383.patch.292188e9d170@nixpkgs.nixlore.dev>
In-Reply-To: <262383@nixpkgs.nixlore.dev>
References: <262383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262383/commits/292188e9d17029f26a8127bdc39f886eab3c6e6f
X-GitHub-Login: walkah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/iroh/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/iroh/default.nix b/pkgs/applications/networking/iroh/default.nix
index 1905bcc9294e..aafede68e599 100644
--- a/pkgs/applications/networking/iroh/default.nix
+++ b/pkgs/applications/networking/iroh/default.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "iroh";
-  version = "0.7.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "n0-computer";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-OnAjF+c66fzUx9gi6XQ/845ila4MCfRaI10VmkfAU2Y=";
+    hash = "sha256-X11GfsyNwoEDVe/MWrHt4ULXTX1+ZfJHsTvaOEFptOo=";
   };
 
-  cargoHash = "sha256-gDsCWfr9xkYyXhKgLDAeXMyXbRS/xijECPe5cLHAcXQ=";
+  cargoHash = "sha256-ozCkm7cgwP5O+e6+JMpKRlyg03R8cS9rGzgGYL3ELdI=";
 
   buildInputs = lib.optionals stdenv.isDarwin (
     with darwin.apple_sdk.frameworks; [
