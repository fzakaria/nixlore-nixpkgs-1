From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] waylyrics: add aleksana as maintainer
Date: Fri, 09 Feb 2024 12:02:50 +0000
Message-ID: <287475.patch.7b1506bb9b7e@nixpkgs.nixlore.dev>
In-Reply-To: <287475@nixpkgs.nixlore.dev>
References: <287475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287475/commits/7b1506bb9b7e7b560e5786ec07a61ad92beba99e
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/waylyrics/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/waylyrics/default.nix b/pkgs/applications/audio/waylyrics/default.nix
index e1432ee8e793..6cacebede392 100644
--- a/pkgs/applications/audio/waylyrics/default.nix
+++ b/pkgs/applications/audio/waylyrics/default.nix
@@ -55,7 +55,7 @@ rustPlatform.buildRustPackage rec {
     description = "Desktop lyrics with QQ and NetEase Music source";
     homepage = "https://github.com/poly000/waylyrics";
     license = with licenses; [ mit cc-by-40 ];
-    maintainers = [ maintainers.shadowrz ];
+    maintainers = with maintainers; [ shadowrz aleksana ];
     platforms = platforms.linux;
   };
 }
