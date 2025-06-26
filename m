From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-firmware: 20250621 -> 20250624
Date: Thu, 26 Jun 2025 13:10:47 +0000
Message-ID: <420231.patch.04214f79b664@nixpkgs.nixlore.dev>
In-Reply-To: <420231@nixpkgs.nixlore.dev>
References: <420231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420231/commits/04214f79b66457a9557d9a784ed8cf368ca39d83
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-firmware/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/linux-firmware/package.nix b/pkgs/by-name/li/linux-firmware/package.nix
index 0d5d85f58ec5..0ced82f6cc5e 100644
--- a/pkgs/by-name/li/linux-firmware/package.nix
+++ b/pkgs/by-name/li/linux-firmware/package.nix
@@ -22,13 +22,13 @@ let
 in
 stdenvNoCC.mkDerivation rec {
   pname = "linux-firmware";
-  version = "20250621"; # not a real tag, but the current stable tag breaks some AMD GPUs entirely
+  version = "20250624"; # not a real tag, but the current stable tag breaks some AMD GPUs entirely
 
   src = fetchFromGitLab {
     owner = "kernel-firmware";
     repo = "linux-firmware";
-    rev = "49c833a10ad96a61a218d28028aed20aeeac124c";
-    hash = "sha256-Pz/k/ol0NRIHv/AdridwoBPDLsd0rfDAj31Paq4mPpU=";
+    rev = "b05fabcd6f2a16d50b5f86c389dde7a33f00bb81";
+    hash = "sha256-AvSsyfKP57Uhb3qMrf6PpNHKbXhD9IvFT1kcz5J7khM=";
   };
 
   postUnpack = ''
