From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minesweep-rs: disable r-ryantm auto update
Date: Thu, 08 Feb 2024 08:37:41 +0000
Message-ID: <287201.patch.da9e28dadd76@nixpkgs.nixlore.dev>
In-Reply-To: <287201@nixpkgs.nixlore.dev>
References: <287201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287201/commits/da9e28dadd76e120f76bbfac7ebb13a81f0479e3
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minesweep-rs/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/minesweep-rs/default.nix b/pkgs/games/minesweep-rs/default.nix
index 034b3107959c..0e290980761c 100644
--- a/pkgs/games/minesweep-rs/default.nix
+++ b/pkgs/games/minesweep-rs/default.nix
@@ -1,3 +1,5 @@
+# nixpkgs-update: no auto update
+
 { lib
 , rustPlatform
 , fetchFromGitHub
