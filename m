From: "Mori Zen" <71zenith@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre: add fonttools dependency
Date: Mon, 26 Aug 2024 11:08:24 +0000
Message-ID: <337442.patch.158dc86ab0cb@nixpkgs.nixlore.dev>
In-Reply-To: <337442@nixpkgs.nixlore.dev>
References: <337442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337442/commits/158dc86ab0cbd8fd13f7e51caecbe07ae2e7ec30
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
