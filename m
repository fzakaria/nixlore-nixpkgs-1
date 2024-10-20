From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] birdwatcher: adopt by stv0g
Date: Sun, 20 Oct 2024 14:48:49 +0000
Message-ID: <350032.patch.c93e44748e4d@nixpkgs.nixlore.dev>
In-Reply-To: <350032@nixpkgs.nixlore.dev>
References: <350032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350032/commits/c93e44748e4de384a39c6811f176808eadb6d423
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/birdwatcher/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/birdwatcher/default.nix b/pkgs/servers/birdwatcher/default.nix
index cca210e4a1bc..82c565317dd3 100644
--- a/pkgs/servers/birdwatcher/default.nix
+++ b/pkgs/servers/birdwatcher/default.nix
@@ -28,7 +28,7 @@ buildGoModule rec {
     description = "Small HTTP server meant to provide an API defined by Barry O'Donovan's birds-eye to the BIRD internet routing daemon";
     changelog = "https://github.com/alice-lg/birdwatcher/blob/master/CHANGELOG";
     license = licenses.bsd3;
-    maintainers = [ ];
+    maintainers = with maintainers; [ stv0g ];
     mainProgram = "birdwatcher";
   };
 }
