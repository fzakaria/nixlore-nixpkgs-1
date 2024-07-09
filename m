From: "Matteo Pacini" <matteo@codecraft.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotify: add darwin maintainer
Date: Tue, 09 Jul 2024 19:07:28 +0000
Message-ID: <325912.patch.8aa979f8f9da@nixpkgs.nixlore.dev>
In-Reply-To: <325912@nixpkgs.nixlore.dev>
References: <325912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325912/commits/8aa979f8f9dadc136a28ce42bcb18e1ba7b222dd
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/spotify/darwin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/spotify/darwin.nix b/pkgs/applications/audio/spotify/darwin.nix
index cb21e441fdf7..8304bdf3a15d 100644
--- a/pkgs/applications/audio/spotify/darwin.nix
+++ b/pkgs/applications/audio/spotify/darwin.nix
@@ -36,6 +36,6 @@ stdenv.mkDerivation {
   '';
 
   meta = meta // {
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ matteopacini ];
   };
 }
