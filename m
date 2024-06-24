From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] lz4: add myself as a maintainer
Date: Mon, 24 Jun 2024 10:32:39 +0000
Message-ID: <322145.patch.8c06a67b6745@nixpkgs.nixlore.dev>
In-Reply-To: <322145@nixpkgs.nixlore.dev>
References: <322145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322145/commits/8c06a67b6745ca719efb1fc07600456e64a5706d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/lz4/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/compression/lz4/default.nix b/pkgs/tools/compression/lz4/default.nix
index 49927a9ffbc0..67bc9016cace 100644
--- a/pkgs/tools/compression/lz4/default.nix
+++ b/pkgs/tools/compression/lz4/default.nix
@@ -57,5 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = with licenses; [ bsd2 gpl2Plus ];
     platforms = platforms.all;
     mainProgram = "lz4";
+    maintainers = [ maintainers.tobim ];
   };
 })
