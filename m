From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lout: 3.43.1 -> 3.43.2
Date: Wed, 21 May 2025 12:46:01 +0000
Message-ID: <409403.patch.bead97f7da88@nixpkgs.nixlore.dev>
In-Reply-To: <409403@nixpkgs.nixlore.dev>
References: <409403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409403/commits/bead97f7da88d3385ce5864916fa4242d00a170c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lout/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/lout/package.nix b/pkgs/by-name/lo/lout/package.nix
index 44b01867093c..38abe5edf0cf 100644
--- a/pkgs/by-name/lo/lout/package.nix
+++ b/pkgs/by-name/lo/lout/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "lout";
-  version = "3.43.1";
+  version = "3.43.2";
 
   src = fetchFromGitHub {
     owner = "william8000";
     repo = "lout";
     rev = version;
-    hash = "sha256-bXLhkJqhv8pftDZYv6vn9ycy5u3vde+m3gCPvWJz2M8=";
+    hash = "sha256-8WMRnlb1EGtUo8g9yoIBinKb1ICZMqUZka/5950Lc1M=";
   };
 
   buildInputs = [ ghostscript ];
