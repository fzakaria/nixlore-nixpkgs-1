From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] rmapi: set meta.mainProgram
Date: Sun, 24 Dec 2023 11:17:44 +0000
Message-ID: <276453.patch.64e8f37d3e5b@nixpkgs.nixlore.dev>
In-Reply-To: <276453@nixpkgs.nixlore.dev>
References: <276453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276453/commits/64e8f37d3e5be91e5cd4d3c8fbbef51119da1953
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One fewer warning when using `lib.getExe`.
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
