From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] totp-cli: 1.8.7 -> 1.8.8
Date: Sun, 15 Dec 2024 03:09:50 +0000
Message-ID: <365290.patch.1a268d3aa045@nixpkgs.nixlore.dev>
In-Reply-To: <365290@nixpkgs.nixlore.dev>
References: <365290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365290/commits/1a268d3aa045a2da29d0a6195439d25fa631bd4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/totp-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/totp-cli/package.nix b/pkgs/by-name/to/totp-cli/package.nix
index 39db0a9682cc..398e7adde4e9 100644
--- a/pkgs/by-name/to/totp-cli/package.nix
+++ b/pkgs/by-name/to/totp-cli/package.nix
@@ -6,7 +6,7 @@
 }:
 let
   pname = "totp-cli";
-  version = "1.8.7";
+  version = "1.8.8";
 in
 buildGoModule {
   inherit pname version;
@@ -15,10 +15,10 @@ buildGoModule {
     owner = "yitsushi";
     repo = "totp-cli";
     rev = "refs/tags/v${version}";
-    hash = "sha256-WCPDrKGIRrYJFeozXtf8YPgHJ8m6DAsMBD8Xgjvclvc=";
+    hash = "sha256-aYTOtel7ZPDNF8/3mpk/dchBHzoA3ZDnViidQ/N9+As=";
   };
 
-  vendorHash = "sha256-VTlSnw3TyVOQPU+nMDhRtyUrBID2zesGeG2CgDyjwWY=";
+  vendorHash = "sha256-yicJjDFdvQ9EEF37pn3wHuLTVzpmBC8DwexgX7lGmh0=";
 
   nativeBuildInputs = [ installShellFiles ];
 
