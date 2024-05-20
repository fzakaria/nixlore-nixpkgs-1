From: "Tomo" <68489118+tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mpack: adopt
Date: Mon, 20 May 2024 23:33:49 +0000
Message-ID: <313259.patch.84b113b900e6@nixpkgs.nixlore.dev>
In-Reply-To: <313259@nixpkgs.nixlore.dev>
References: <313259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313259/commits/84b113b900e65f0434a9847222f3f0ad440df552
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpack/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mp/mpack/package.nix b/pkgs/by-name/mp/mpack/package.nix
index 3722d5c610e2..1f1de3817ff7 100644
--- a/pkgs/by-name/mp/mpack/package.nix
+++ b/pkgs/by-name/mp/mpack/package.nix
@@ -40,5 +40,6 @@ stdenv.mkDerivation rec {
     description = "Utilities for encoding and decoding binary files in MIME";
     license = licenses.free;
     platforms = platforms.linux;
+    maintainers = with maintainers; [ tomodachi94 ];
   };
 }
