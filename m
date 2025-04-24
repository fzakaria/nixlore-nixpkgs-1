From: "Marc Fontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/by-name/cs/csdreti/package.nix
Date: Thu, 24 Apr 2025 20:57:09 +0000
Message-ID: <401555.patch.4ecc2b9c827f@nixpkgs.nixlore.dev>
In-Reply-To: <401555@nixpkgs.nixlore.dev>
References: <401555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401555/commits/4ecc2b9c827f9d0ed809194a5dd9aab972f4b4c2
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/by-name/cs/csdreti/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cs/csdreti/package.nix b/pkgs/by-name/cs/csdreti/package.nix
index 784b9a9e2163..e61d13b3d27c 100644
--- a/pkgs/by-name/cs/csdreti/package.nix
+++ b/pkgs/by-name/cs/csdreti/package.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Only;
     platforms = platforms.unix;
     broken = stdenv.hostPlatform.isDarwin;
-    maintainers = teams.c3d2.members ++ [ maintainers.mafo ];
+    maintainers = [ maintainers.mafo ];
+    teams = [ teams.c3d2 ];
   };
 }
