From: "qubitnano" <shane.longshore@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unifi7: 7.5.187 -> 7.5.187-f57f5bf7ab
Date: Fri, 12 Jan 2024 18:53:59 +0000
Message-ID: <280557.patch.304e78dd36da@nixpkgs.nixlore.dev>
In-Reply-To: <280557@nixpkgs.nixlore.dev>
References: <280557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280557/commits/304e78dd36da1be44b613e0028cd1360d2415532
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3dc8f5f83193cb6d03172a6b011427a93fe1e767)
---
 pkgs/servers/unifi/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/unifi/default.nix b/pkgs/servers/unifi/default.nix
index c961321a875f..0346ca219514 100644
--- a/pkgs/servers/unifi/default.nix
+++ b/pkgs/servers/unifi/default.nix
@@ -67,6 +67,7 @@ in rec {
 
   unifi7 = generic {
     version = "7.5.187";
+    suffix = "-f57f5bf7ab";
     sha256 = "sha256-a5kl8gZbRnhS/p1imPl7soM0/QSFHdM0+2bNmDfc1mY=";
   };
 }
