From: "qubitnano" <shane.longshore@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unifi7: 7.5.187 -> 7.5.187-f57f5bf7ab
Date: Sat, 23 Dec 2023 00:35:51 +0000
Message-ID: <276171.patch.3dc8f5f83193@nixpkgs.nixlore.dev>
In-Reply-To: <276171@nixpkgs.nixlore.dev>
References: <276171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276171/commits/3dc8f5f83193cb6d03172a6b011427a93fe1e767
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/unifi/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/unifi/default.nix b/pkgs/servers/unifi/default.nix
index 6390d384a35a..1c2c424752bc 100644
--- a/pkgs/servers/unifi/default.nix
+++ b/pkgs/servers/unifi/default.nix
@@ -67,6 +67,7 @@ in rec {
 
   unifi7 = generic {
     version = "7.5.187";
+    suffix = "-f57f5bf7ab";
     sha256 = "sha256-a5kl8gZbRnhS/p1imPl7soM0/QSFHdM0+2bNmDfc1mY=";
   };
 
