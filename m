From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] net-news-wire: add DimitarNestorov to maintainers
Date: Sat, 04 Jan 2025 17:41:15 +0000
Message-ID: <370920.patch.cf149e963314@nixpkgs.nixlore.dev>
In-Reply-To: <370920@nixpkgs.nixlore.dev>
References: <370920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370920/commits/cf149e96331407531900337cb7be6f7c22aa3875
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/net-news-wire/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/net-news-wire/package.nix b/pkgs/by-name/ne/net-news-wire/package.nix
index 8c3b3bed2607..33f740b4a1bb 100644
--- a/pkgs/by-name/ne/net-news-wire/package.nix
+++ b/pkgs/by-name/ne/net-news-wire/package.nix
@@ -38,7 +38,10 @@ stdenvNoCC.mkDerivation rec {
     changelog = "https://github.com/Ranchero-Software/NetNewsWire/releases/tag/mac-${version}";
     license = licenses.mit;
     platforms = platforms.darwin;
-    maintainers = with maintainers; [ jakuzure ];
+    maintainers = with maintainers; [
+      jakuzure
+      DimitarNestorov
+    ];
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 }
