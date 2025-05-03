From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-lambda-rie: remove teto from maintainers
Date: Sat, 03 May 2025 18:52:26 +0000
Message-ID: <403983.patch.df512e09a781@nixpkgs.nixlore.dev>
In-Reply-To: <403983@nixpkgs.nixlore.dev>
References: <403983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403983/commits/df512e09a7818aefec8405a8f53683068dc5901e
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont use it. I dont mind if we get rid of it
---
 pkgs/by-name/aw/aws-lambda-rie/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/aw/aws-lambda-rie/package.nix b/pkgs/by-name/aw/aws-lambda-rie/package.nix
index bd53d7a73108..a5fe80fb2b7e 100644
--- a/pkgs/by-name/aw/aws-lambda-rie/package.nix
+++ b/pkgs/by-name/aw/aws-lambda-rie/package.nix
@@ -25,6 +25,6 @@ buildGoModule rec {
     mainProgram = "aws-lambda-rie";
     homepage = "https://github.com/aws/aws-lambda-runtime-interface-emulator";
     license = licenses.asl20;
-    maintainers = with maintainers; [ teto ];
+    maintainers = [ ];
   };
 }
