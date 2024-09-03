From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] astartectl: 23.5.1 -> 23.5.2
Date: Tue, 03 Sep 2024 00:47:41 +0000
Message-ID: <339132.patch.8c23073887d0@nixpkgs.nixlore.dev>
In-Reply-To: <339132@nixpkgs.nixlore.dev>
References: <339132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339132/commits/8c23073887d008daa38127b9e27169b3240b7a64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/astartectl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/astartectl/package.nix b/pkgs/by-name/as/astartectl/package.nix
index 4dcd046570e9..4e6f2af641ec 100644
--- a/pkgs/by-name/as/astartectl/package.nix
+++ b/pkgs/by-name/as/astartectl/package.nix
@@ -5,7 +5,7 @@
 }:
 buildGoModule rec {
   pname = "astartectl";
-  version = "23.5.1";
+  version = "23.5.2";
 
   # Workaround for go vendor failing
   # https://github.com/astarte-platform/astartectl/pull/244
@@ -15,10 +15,10 @@ buildGoModule rec {
     owner = "astarte-platform";
     repo = "astartectl";
     rev = "v${version}";
-    hash = "sha256-ntlLk7soiZq6Ql6k/RG9PdHawguRV6Wha8C+5FM+2og=";
+    hash = "sha256-EIyta/10K6WQ1vzQZryz+c3K2AwMOUUQCw5f4Wkp6Yk=";
   };
 
-  vendorHash = "sha256-3k/G7fLll19XG2RU8YsepWv8BtkCmiLg4/c7lSvx+9k=";
+  vendorHash = "sha256-NWPLHbUHrk/oJXCOJF8kKhQiZR8aqZChxuz73Acu1cM=";
 
   nativeBuildInputs = [ installShellFiles ];
 
