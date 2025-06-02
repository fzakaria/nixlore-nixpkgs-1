From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] coltrane: fix typo in meta description
Date: Mon, 02 Jun 2025 15:17:12 +0000
Message-ID: <413258.patch.636f01c8696a@nixpkgs.nixlore.dev>
In-Reply-To: <413258@nixpkgs.nixlore.dev>
References: <413258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413258/commits/636f01c8696a525ece4a32293d6f9c61e488ab61
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coltrane/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coltrane/package.nix b/pkgs/by-name/co/coltrane/package.nix
index 10f8bf3d69c2..d9cd33fc0c61 100644
--- a/pkgs/by-name/co/coltrane/package.nix
+++ b/pkgs/by-name/co/coltrane/package.nix
@@ -16,7 +16,7 @@ bundlerApp {
     description = "Music calculation library/CLI";
     longDescription = ''
       coltrane allows to search for Notes, Chords, Scales for
-      guitar, bass, piano and ukelele
+      guitar, bass, piano and ukulele
     '';
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ panaeon ];
