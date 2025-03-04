From: "ChaosAttractor" <lostattractor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbittorrent-enhanced: 5.0.3.10 -> 5.0.4.10
Date: Tue, 04 Mar 2025 08:41:57 +0000
Message-ID: <386949.patch.2ebf838d11e9@nixpkgs.nixlore.dev>
In-Reply-To: <386949@nixpkgs.nixlore.dev>
References: <386949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386949/commits/2ebf838d11e9bbe68d5bf5fee43b74a950278605
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/c0re100/qBittorrent-Enhanced-Edition/compare/release-5.0.3.10...release-5.0.4.10

Changelog: https://github.com/c0re100/qBittorrent-Enhanced-Edition/blob/release-5.0.4.10/Changelog
---
 pkgs/by-name/qb/qbittorrent-enhanced/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qb/qbittorrent-enhanced/package.nix b/pkgs/by-name/qb/qbittorrent-enhanced/package.nix
index b1aff2a81540..2f92d753bb75 100644
--- a/pkgs/by-name/qb/qbittorrent-enhanced/package.nix
+++ b/pkgs/by-name/qb/qbittorrent-enhanced/package.nix
@@ -7,13 +7,13 @@
 
 (qbittorrent.override { inherit guiSupport; }).overrideAttrs (old: rec {
   pname = "qbittorrent-enhanced" + lib.optionalString (!guiSupport) "-nox";
-  version = "5.0.3.10";
+  version = "5.0.4.10";
 
   src = fetchFromGitHub {
     owner = "c0re100";
     repo = "qBittorrent-Enhanced-Edition";
     rev = "release-${version}";
-    hash = "sha256-efQFjdJeVMrPvCQ5aYtUb65hozKc73MnP0/Kheti9BI=";
+    hash = "sha256-qYGDPEg4BZZgHschgFjp23EnmaBtmM+UNoC2Lympt/g=";
   };
 
   meta = old.meta // {
