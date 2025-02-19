From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/50] notation: unpin golang
Date: Wed, 19 Feb 2025 09:48:13 +0000
Message-ID: <383299.patch.397233aacde5@nixpkgs.nixlore.dev>
In-Reply-To: <383299@nixpkgs.nixlore.dev>
References: <383299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383299/commits/397233aacde549a05a5575179980a96c17ffe83e
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fa5223b6e506..c905ff255ee9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4340,9 +4340,7 @@ with pkgs;
 
   nlopt = callPackage ../development/libraries/nlopt { octave = null; };
 
-  notation = callPackage ../by-name/no/notation/package.nix {
-    buildGoModule = buildGo123Module;
-  };
+  notation = callPackage ../by-name/no/notation/package.nix { };
 
   nsjail = callPackage ../tools/security/nsjail {
     protobuf = protobuf_21;
