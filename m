From: "Chris Montgomery" <chmont@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] beets: add @montchr as co-maintainer
Date: Fri, 22 Nov 2024 07:37:35 +0000
Message-ID: <358086.patch.ee14c24d032e@nixpkgs.nixlore.dev>
In-Reply-To: <358086@nixpkgs.nixlore.dev>
References: <358086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358086/commits/ee14c24d032e92b8dbc93b0b0c75d6da114edc48
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
index c8064a6310d0..2634d52c10bc 100644
--- a/pkgs/tools/audio/beets/common.nix
+++ b/pkgs/tools/audio/beets/common.nix
@@ -174,7 +174,7 @@ EOF
     description = "Music tagger and library organizer";
     homepage = "https://beets.io";
     license = licenses.mit;
-    maintainers = with maintainers; [ aszlig doronbehar lovesegfault pjones ];
+    maintainers = with maintainers; [ aszlig doronbehar lovesegfault montchr pjones ];
     platforms = platforms.linux ++ platforms.darwin;
     mainProgram = "beet";
   };
