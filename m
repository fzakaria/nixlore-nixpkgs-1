From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmapi: set meta.mainProgram
Date: Fri, 29 Dec 2023 15:19:11 +0000
Message-ID: <277554.patch.ffaf67c78da6@nixpkgs.nixlore.dev>
In-Reply-To: <277554@nixpkgs.nixlore.dev>
References: <277554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277554/commits/ffaf67c78da6c2564d70f168188289ffaa2424f8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One fewer warning when using `lib.getExe`.

(cherry picked from commit 78ea7eac56c9454d57365e3a68c366a8a4c07375)
---
 pkgs/applications/misc/remarkable/rmapi/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/remarkable/rmapi/default.nix b/pkgs/applications/misc/remarkable/rmapi/default.nix
index b09e0fe04724..585a18bb3432 100644
--- a/pkgs/applications/misc/remarkable/rmapi/default.nix
+++ b/pkgs/applications/misc/remarkable/rmapi/default.nix
@@ -21,5 +21,6 @@ buildGoModule rec {
     changelog = "https://github.com/juruen/rmapi/blob/v${version}/CHANGELOG.md";
     license = licenses.agpl3Only;
     maintainers = [ maintainers.nickhu ];
+    mainProgram = "rmapi";
   };
 }
