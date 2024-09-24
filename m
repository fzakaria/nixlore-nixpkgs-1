From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] immich: clean up after update script
Date: Tue, 24 Sep 2024 15:56:55 +0000
Message-ID: <344237.patch.797b7e1ce711@nixpkgs.nixlore.dev>
In-Reply-To: <344237@nixpkgs.nixlore.dev>
References: <344237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344237/commits/797b7e1ce7115a08b476fcc85dec675f6eb15fb7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immich/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/im/immich/update.sh b/pkgs/by-name/im/immich/update.sh
index 1558577b8b60..a1a5e2e0585c 100755
--- a/pkgs/by-name/im/immich/update.sh
+++ b/pkgs/by-name/im/immich/update.sh
@@ -41,4 +41,4 @@ for npm_component in cli server web "open-api/typescript-sdk"; do
 done
 
 rm "$lock"
-cp "$sources_tmp" sources.json
+mv "$sources_tmp" sources.json
