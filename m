From: "t4ccer" <t4ccer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] release-haskell: enable pakcs
Date: Thu, 03 Oct 2024 22:50:47 +0000
Message-ID: <346268.patch.85498c9f0405@nixpkgs.nixlore.dev>
In-Reply-To: <346268@nixpkgs.nixlore.dev>
References: <346268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346268/commits/85498c9f0405b46dc6ab7990fa3d904152c86864
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 65f0ad17b512..c1de3519f930 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -347,7 +347,7 @@ let
         nvfetcher
         oama
         ormolu
-        # pakcs broken by set-extra on 2024-03-15
+        pakcs
         pandoc
         place-cursor-at
         pinboard-notes-backup
