From: "n" <twohexed@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs/yabar: programs.yabar.package description update #391516
Date: Thu, 20 Mar 2025 09:04:38 +0000
Message-ID: <391519.patch.453ec7ffd30d@nixpkgs.nixlore.dev>
In-Reply-To: <391519@nixpkgs.nixlore.dev>
References: <391519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391519/commits/453ec7ffd30d7060f23297d2f72b9e1b5eb6cbb2
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nothing major; only improved the description; does it look alright?
---
 nixos/modules/programs/yabar.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/programs/yabar.nix b/nixos/modules/programs/yabar.nix
index c9275889927b..08d7036a3e39 100644
--- a/nixos/modules/programs/yabar.nix
+++ b/nixos/modules/programs/yabar.nix
@@ -79,8 +79,7 @@ in
       description = ''
         The package which contains the `yabar` binary.
 
-        Nixpkgs provides the `yabar` and `yabar-unstable`,
-        so it's possible to choose.
+        Nixpkgs offers both a stable (`yabar`) and unstable (`yabar-unstable`) version of Yabar.
       '';
     };
 
