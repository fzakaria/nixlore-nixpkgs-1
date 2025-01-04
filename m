From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] net-news-wire: add `meta.sourceProvenance`
Date: Sat, 04 Jan 2025 17:41:14 +0000
Message-ID: <370920.patch.14ae86ce16ac@nixpkgs.nixlore.dev>
In-Reply-To: <370920@nixpkgs.nixlore.dev>
References: <370920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370920/commits/14ae86ce16acf8939c854c9624a36fd8d289ccb5
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/net-news-wire/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/net-news-wire/package.nix b/pkgs/by-name/ne/net-news-wire/package.nix
index e618bace6466..8c3b3bed2607 100644
--- a/pkgs/by-name/ne/net-news-wire/package.nix
+++ b/pkgs/by-name/ne/net-news-wire/package.nix
@@ -39,5 +39,6 @@ stdenvNoCC.mkDerivation rec {
     license = licenses.mit;
     platforms = platforms.darwin;
     maintainers = with maintainers; [ jakuzure ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 }
