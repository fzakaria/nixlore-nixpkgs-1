From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: 1.82.0 -> 1.82.2
Date: Fri, 11 Apr 2025 01:34:21 +0000
Message-ID: <397850.patch.bf5e6968601e@nixpkgs.nixlore.dev>
In-Reply-To: <397850@nixpkgs.nixlore.dev>
References: <397850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397850/commits/bf5e6968601eef3a7997627e7e23108ed1cd68fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailscale/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 40d1d302c0dd..83e1cf2ea6a3 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -24,7 +24,7 @@
 }:
 
 let
-  version = "1.82.0";
+  version = "1.82.2";
 in
 buildGoModule {
   pname = "tailscale";
@@ -39,7 +39,7 @@ buildGoModule {
     owner = "tailscale";
     repo = "tailscale";
     rev = "v${version}";
-    hash = "sha256-/8MJE1Io0MRSUXiFirYDn6FH2qkWQHE7Fl3nJLjieDw=";
+    hash = "sha256-kqexwOu6vk91A10x+W747iImH9UcTNPObxnRHNq34JA=";
   };
 
   vendorHash = "sha256-SiUkN6BQK1IQmLfkfPetzvYqRu9ENK6+6txtGxegF5Y=";
