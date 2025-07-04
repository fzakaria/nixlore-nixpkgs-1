From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quiet: 5.1.2 -> 6.0.0
Date: Fri, 04 Jul 2025 09:25:19 +0000
Message-ID: <422353.patch.341232cc4c28@nixpkgs.nixlore.dev>
In-Reply-To: <422353@nixpkgs.nixlore.dev>
References: <422353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422353/commits/341232cc4c28d75f5bfb8b971613ff89c40eecab
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quiet/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/quiet/package.nix b/pkgs/by-name/qu/quiet/package.nix
index be233e2ce92e..a253ff36d3e8 100644
--- a/pkgs/by-name/qu/quiet/package.nix
+++ b/pkgs/by-name/qu/quiet/package.nix
@@ -9,7 +9,7 @@
 
 let
   pname = "quiet";
-  version = "5.1.2";
+  version = "6.0.0";
 
   meta = {
     description = "Private, p2p alternative to Slack and Discord built on Tor & IPFS";
