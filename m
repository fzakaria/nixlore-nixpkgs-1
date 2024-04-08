From: "Hrishikesh Barman" <oss@geekodour.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] fixup! goose: update test skip list with newer tests
Date: Mon, 08 Apr 2024 02:47:20 +0000
Message-ID: <302481.patch.43487d0f4b75@nixpkgs.nixlore.dev>
In-Reply-To: <302481@nixpkgs.nixlore.dev>
References: <302481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302481/commits/43487d0f4b75e94fdb7a6da6083d4a7fc2655c53
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/goose/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/misc/goose/default.nix b/pkgs/tools/misc/goose/default.nix
index 4113e539dc1e..aec189dc528c 100644
--- a/pkgs/tools/misc/goose/default.nix
+++ b/pkgs/tools/misc/goose/default.nix
@@ -48,5 +48,3 @@ buildGoModule rec {
     mainProgram = "goose";
   };
 }
-
-
