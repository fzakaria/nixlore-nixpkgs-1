From: "Gary Guo" <gary@garyguo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unifi7: fix download url
Date: Sat, 06 Jan 2024 18:06:36 +0000
Message-ID: <279206.patch.cd2c71fe5b64@nixpkgs.nixlore.dev>
In-Reply-To: <279206@nixpkgs.nixlore.dev>
References: <279206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279206/commits/cd2c71fe5b6496bf5e57aa985b433aabdcb75de8
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unsuffixed URL returns 404 now. Change to the URL linked to in the release
page:

https://community.ui.com/releases/UniFi-Network-Application-7-5-187/408b64c5-a485-4a37-843c-31e87140be64
---
 pkgs/servers/unifi/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/unifi/default.nix b/pkgs/servers/unifi/default.nix
index e93fafd4505e..9a9df286dc3a 100644
--- a/pkgs/servers/unifi/default.nix
+++ b/pkgs/servers/unifi/default.nix
@@ -67,6 +67,7 @@ in rec {
 
   unifi7 = generic {
     version = "7.5.187";
+    suffix = "-f57f5bf7ab";
     sha256 = "sha256-a5kl8gZbRnhS/p1imPl7soM0/QSFHdM0+2bNmDfc1mY=";
   };
 
