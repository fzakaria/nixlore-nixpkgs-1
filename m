From: "Mori Zen" <71zenith@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre: add missing fonttools dependency
Date: Mon, 26 Aug 2024 17:34:56 +0000
Message-ID: <337512.patch.c8f49fb36a82@nixpkgs.nixlore.dev>
In-Reply-To: <337512@nixpkgs.nixlore.dev>
References: <337512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337512/commits/c8f49fb36a82008ad7c1ad85f47353989c5153a9
X-GitHub-Login: 71zenith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/calibre/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
index 61a0b3b3e81a..8810022d13ec 100644
--- a/pkgs/applications/misc/calibre/default.nix
+++ b/pkgs/applications/misc/calibre/default.nix
@@ -103,6 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
         dnspython
         faust-cchardet
         feedparser
+        fonttools
         html2text
         html5-parser
         lxml
