From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] hmmer: change license from gpl3 to bsd3
Date: Fri, 03 Jan 2025 04:58:28 +0000
Message-ID: <370495.patch.9e00c8a8519b@nixpkgs.nixlore.dev>
In-Reply-To: <370495@nixpkgs.nixlore.dev>
References: <370495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370495/commits/9e00c8a8519bf11c7f58e765daf0279d68c5723b
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hm/hmmer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hm/hmmer/package.nix b/pkgs/by-name/hm/hmmer/package.nix
index 9a3d0a364082..c05ccd065d04 100644
--- a/pkgs/by-name/hm/hmmer/package.nix
+++ b/pkgs/by-name/hm/hmmer/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "http://hmmer.org/";
     changelog = "https://github.com/EddyRivasLab/hmmer/blob/hmmer-${version}/release-notes/RELEASE-${version}.md";
-    license = licenses.gpl3;
+    license = licenses.bsd3;
     maintainers = [ maintainers.iimog ];
     platforms = lib.platforms.unix;
   };
