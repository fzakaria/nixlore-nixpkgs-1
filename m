From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] p11-kit: add meta.mainProgram
Date: Wed, 15 Jan 2025 00:06:56 +0000
Message-ID: <373891.patch.6fd56f4dc8ca@nixpkgs.nixlore.dev>
In-Reply-To: <373891@nixpkgs.nixlore.dev>
References: <373891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373891/commits/6fd56f4dc8caebb05e777b530eccd96ef9a87a20
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/p1/p11-kit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/p1/p11-kit/package.nix b/pkgs/by-name/p1/p11-kit/package.nix
index 48aa86acd92e..ecef4be12433 100644
--- a/pkgs/by-name/p1/p11-kit/package.nix
+++ b/pkgs/by-name/p1/p11-kit/package.nix
@@ -96,5 +96,6 @@ stdenv.mkDerivation rec {
     ];
     platforms = platforms.all;
     license = licenses.bsd3;
+    mainProgram = "p11-kit";
   };
 }
