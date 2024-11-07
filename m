From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tyson: change homepage to new name
Date: Thu, 07 Nov 2024 14:25:48 +0000
Message-ID: <354242.patch.16956ab47c57@nixpkgs.nixlore.dev>
In-Reply-To: <354242@nixpkgs.nixlore.dev>
References: <354242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354242/commits/16956ab47c576c35ba3cccda421f8dee427d4223
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/tyson/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/tyson/default.nix b/pkgs/development/tools/misc/tyson/default.nix
index 7140aaa55c5b..ace33ac47201 100644
--- a/pkgs/development/tools/misc/tyson/default.nix
+++ b/pkgs/development/tools/misc/tyson/default.nix
@@ -37,8 +37,8 @@ buildGoModule rec {
   meta = with lib; {
     description = "TypeScript as a configuration language";
     mainProgram = "tyson";
-    homepage = "https://github.com/jetpack-io/tyson";
-    changelog = "https://github.com/jetpack-io/tyson/releases/tag/${src.rev}";
+    homepage = "https://github.com/jetify-com/tyson";
+    changelog = "https://github.com/jetify-com/tyson/releases/tag/${src.rev}";
     license = licenses.asl20;
     maintainers = with maintainers; [ figsoda ];
   };
