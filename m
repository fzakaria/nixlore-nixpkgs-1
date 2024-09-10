From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] astartectl: 23.5.2 -> 24.5.0
Date: Tue, 10 Sep 2024 10:00:14 +0000
Message-ID: <340973.patch.d571aab7c0e6@nixpkgs.nixlore.dev>
In-Reply-To: <340973@nixpkgs.nixlore.dev>
References: <340973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340973/commits/d571aab7c0e68ebfdab504757e7e618a59fc770b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/astartectl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/astartectl/package.nix b/pkgs/by-name/as/astartectl/package.nix
index 4e6f2af641ec..361f77ff763f 100644
--- a/pkgs/by-name/as/astartectl/package.nix
+++ b/pkgs/by-name/as/astartectl/package.nix
@@ -5,7 +5,7 @@
 }:
 buildGoModule rec {
   pname = "astartectl";
-  version = "23.5.2";
+  version = "24.5.0";
 
   # Workaround for go vendor failing
   # https://github.com/astarte-platform/astartectl/pull/244
@@ -15,7 +15,7 @@ buildGoModule rec {
     owner = "astarte-platform";
     repo = "astartectl";
     rev = "v${version}";
-    hash = "sha256-EIyta/10K6WQ1vzQZryz+c3K2AwMOUUQCw5f4Wkp6Yk=";
+    hash = "sha256-4Iyd+1hLSatWyeV2J7RSqo2jVEc8dSp5JBObsn3RciI=";
   };
 
   vendorHash = "sha256-NWPLHbUHrk/oJXCOJF8kKhQiZR8aqZChxuz73Acu1cM=";
