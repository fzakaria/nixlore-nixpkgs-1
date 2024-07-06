From: "Matteo Pacini" <matteo@codecraft.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nzbhydra2: add maintainer
Date: Sat, 06 Jul 2024 15:07:07 +0000
Message-ID: <325062.patch.f12c70fb40db@nixpkgs.nixlore.dev>
In-Reply-To: <325062@nixpkgs.nixlore.dev>
References: <325062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325062/commits/f12c70fb40db9bf4f3ef31777c4107433c2b4f70
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nzbhydra2/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/nzbhydra2/default.nix b/pkgs/servers/nzbhydra2/default.nix
index 48a5f5351fec..c2519f151173 100644
--- a/pkgs/servers/nzbhydra2/default.nix
+++ b/pkgs/servers/nzbhydra2/default.nix
@@ -41,7 +41,10 @@ stdenv.mkDerivation rec {
     description = "Usenet meta search";
     homepage = "https://github.com/theotherp/nzbhydra2";
     license = licenses.asl20;
-    maintainers = with maintainers; [ jamiemagee ];
+    maintainers = with maintainers; [
+      jamiemagee
+      matteopacini
+    ];
     platforms = with platforms; linux;
     mainProgram = "nzbhydra2";
   };
