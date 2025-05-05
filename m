From: "LoCrealloc" <loc@locrealloc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qbittorrent-enhanced: 5.0.4.10 -> 5.0.5.10
Date: Mon, 05 May 2025 18:29:48 +0000
Message-ID: <404437.patch.0ef576e3ecd3@nixpkgs.nixlore.dev>
In-Reply-To: <404437@nixpkgs.nixlore.dev>
References: <404437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404437/commits/0ef576e3ecd33fc3e6afc6e895219c1c7aeaf821
X-GitHub-Login: LoCrealloc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qb/qbittorrent-enhanced/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qb/qbittorrent-enhanced/package.nix b/pkgs/by-name/qb/qbittorrent-enhanced/package.nix
index 2f92d753bb75..ed4da5552468 100644
--- a/pkgs/by-name/qb/qbittorrent-enhanced/package.nix
+++ b/pkgs/by-name/qb/qbittorrent-enhanced/package.nix
@@ -7,13 +7,13 @@
 
 (qbittorrent.override { inherit guiSupport; }).overrideAttrs (old: rec {
   pname = "qbittorrent-enhanced" + lib.optionalString (!guiSupport) "-nox";
-  version = "5.0.4.10";
+  version = "5.0.5.10";
 
   src = fetchFromGitHub {
     owner = "c0re100";
     repo = "qBittorrent-Enhanced-Edition";
     rev = "release-${version}";
-    hash = "sha256-qYGDPEg4BZZgHschgFjp23EnmaBtmM+UNoC2Lympt/g=";
+    hash = "sha256-wMPzasrWmPG+iOwUBkbswSMQQBJxq03GVlQg5ck54vQ=";
   };
 
   meta = old.meta // {
