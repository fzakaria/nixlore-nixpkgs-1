From: "div72" <noreply@div72.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gridcoin-research: change supported platforms to unix
Date: Tue, 12 Dec 2023 10:31:45 +0000
Message-ID: <273743.patch.d7606e92709b@nixpkgs.nixlore.dev>
In-Reply-To: <273743@nixpkgs.nixlore.dev>
References: <273743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273743/commits/d7606e92709b84a36d414a0b73c6f2f49e92a0df
X-GitHub-Login: div72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gridcoin supports any platforms, and I just verified that the package
works on AArch64 Darwin.
---
 pkgs/applications/blockchains/gridcoin-research/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/blockchains/gridcoin-research/default.nix b/pkgs/applications/blockchains/gridcoin-research/default.nix
index 2e1b6563afe4..6b9ff5aea98d 100644
--- a/pkgs/applications/blockchains/gridcoin-research/default.nix
+++ b/pkgs/applications/blockchains/gridcoin-research/default.nix
@@ -68,6 +68,6 @@ stdenv.mkDerivation rec {
     homepage = "https://gridcoin.us/";
     license = licenses.mit;
     maintainers = with maintainers; [ gigglesquid ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
