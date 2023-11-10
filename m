From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] heroic: add unzip to FHS env
Date: Fri, 10 Nov 2023 11:57:29 +0000
Message-ID: <266653.patch.982f46e8dec8@nixpkgs.nixlore.dev>
In-Reply-To: <266653@nixpkgs.nixlore.dev>
References: <266653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266653/commits/982f46e8dec8f835f82db78d9d6f0798c6634497
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #262299.
---
 pkgs/games/heroic/fhsenv.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/heroic/fhsenv.nix b/pkgs/games/heroic/fhsenv.nix
index f406cf187b43..24f7c96bc9f9 100644
--- a/pkgs/games/heroic/fhsenv.nix
+++ b/pkgs/games/heroic/fhsenv.nix
@@ -29,6 +29,7 @@ buildFHSEnv {
     perl
     psmisc
     python3
+    unzip
     which
     xorg.xrandr
     zstd
