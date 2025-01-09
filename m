From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limo: set withUnrar to false by default
Date: Thu, 09 Jan 2025 16:03:20 +0000
Message-ID: <372418.patch.71f0060e73bc@nixpkgs.nixlore.dev>
In-Reply-To: <372418@nixpkgs.nixlore.dev>
References: <372418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372418/commits/71f0060e73bc702a5ea865aa542364dd1e1cbc4a
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/limo/package.nix b/pkgs/by-name/li/limo/package.nix
index 372208d9c8b0..7acd6bc5757b 100644
--- a/pkgs/by-name/li/limo/package.nix
+++ b/pkgs/by-name/li/limo/package.nix
@@ -14,7 +14,7 @@
 
   libsForQt5,
 
-  withUnrar ? true,
+  withUnrar ? false,
   unrar, # has an unfree license
 }:
 
