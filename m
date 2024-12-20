From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] libnvidia-container: add msanft as maintainer
Date: Fri, 20 Dec 2024 15:49:51 +0000
Message-ID: <366855.patch.8e4a4a9cb40e@nixpkgs.nixlore.dev>
In-Reply-To: <366855@nixpkgs.nixlore.dev>
References: <366855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366855/commits/8e4a4a9cb40e7d48f6587d7b35cf44742c6ec1d1
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnvidia-container/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libnvidia-container/package.nix b/pkgs/by-name/li/libnvidia-container/package.nix
index 426a802cf001..61b03e7d9c28 100644
--- a/pkgs/by-name/li/libnvidia-container/package.nix
+++ b/pkgs/by-name/li/libnvidia-container/package.nix
@@ -146,6 +146,6 @@ stdenv.mkDerivation rec {
     license = licenses.asl20;
     platforms = platforms.linux;
     mainProgram = "nvidia-container-cli";
-    maintainers = with maintainers; [ cpcloud ];
+    maintainers = with maintainers; [ cpcloud msanft ];
   };
 }
