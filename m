From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/24] pkgs/top-level/release-outpaths.nix: adjust default path value
Date: Fri, 15 Dec 2023 13:40:00 +0000
Message-ID: <274464.patch.bfa4b19e851f@nixpkgs.nixlore.dev>
In-Reply-To: <274464@nixpkgs.nixlore.dev>
References: <274464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274464/commits/bfa4b19e851f5026bbf57acf20c22459042ce288
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-outpaths.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/release-outpaths.nix b/pkgs/top-level/release-outpaths.nix
index ff0fbdb80ea3..72af7ac764ab 100644
--- a/pkgs/top-level/release-outpaths.nix
+++ b/pkgs/top-level/release-outpaths.nix
@@ -5,7 +5,7 @@
 # Vendored from:
 #   https://raw.githubusercontent.com/NixOS/ofborg/74f38efa7ef6f0e8e71ec3bfc675ae4fb57d7491/ofborg/src/outpaths.nix
 { checkMeta
-, path ? ./.
+, path ? ./../..
 }:
 let
   lib = import (path + "/lib");
