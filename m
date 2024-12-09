From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] simulide: set simulide_1_1_0 as default
Date: Mon, 09 Dec 2024 11:24:10 +0000
Message-ID: <363538.patch.efd26167c92e@nixpkgs.nixlore.dev>
In-Reply-To: <363538@nixpkgs.nixlore.dev>
References: <363538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363538/commits/efd26167c92e3d88bc541816c0109dd9e29cf902
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simulide/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/simulide/package.nix b/pkgs/by-name/si/simulide/package.nix
index 60a4bec5c4b3..19465ee749be 100644
--- a/pkgs/by-name/si/simulide/package.nix
+++ b/pkgs/by-name/si/simulide/package.nix
@@ -4,7 +4,7 @@
   fetchbzr,
   fetchFromGitHub,
   libsForQt5,
-  versionNum ? "1.0.0",
+  versionNum ? "1.1.0",
 }:
 
 let
