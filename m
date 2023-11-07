From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] skkDictionaries: add midchildan as maintainer
Date: Tue, 07 Nov 2023 21:01:19 +0000
Message-ID: <266144.patch.7720f1a3f39e@nixpkgs.nixlore.dev>
In-Reply-To: <266144@nixpkgs.nixlore.dev>
References: <266144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266144/commits/7720f1a3f39e297a72c1bbf5b3574a088b0f6e58
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/skk/skk-dicts/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/skk/skk-dicts/default.nix b/pkgs/tools/inputmethods/skk/skk-dicts/default.nix
index d1b6fe0bdce2..9b2dd3c182dd 100644
--- a/pkgs/tools/inputmethods/skk/skk-dicts/default.nix
+++ b/pkgs/tools/inputmethods/skk/skk-dicts/default.nix
@@ -74,7 +74,7 @@ let
             SKK Japanese input method.
           '';
           homepage = "https://github.com/skk-dev/dict";
-          maintainers = with maintainers; [ yuriaisaka ];
+          maintainers = with maintainers; [ yuriaisaka midchildan ];
           platforms = platforms.all;
         };
       };
