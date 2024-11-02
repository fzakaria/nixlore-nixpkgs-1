From: "Youwen Wu" <youwenw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] manga-tui: add youwen5 as maintainer
Date: Sat, 02 Nov 2024 07:01:38 +0000
Message-ID: <353060.patch.fc43091447f9@nixpkgs.nixlore.dev>
In-Reply-To: <353060@nixpkgs.nixlore.dev>
References: <353060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353060/commits/fc43091447f91f867badfcb3f82663817712dda1
X-GitHub-Login: youwen5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manga-tui/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/manga-tui/package.nix b/pkgs/by-name/ma/manga-tui/package.nix
index aafae4ab8464..19a5e56ca4c7 100644
--- a/pkgs/by-name/ma/manga-tui/package.nix
+++ b/pkgs/by-name/ma/manga-tui/package.nix
@@ -44,7 +44,10 @@ rustPlatform.buildRustPackage {
     homepage = "https://github.com/josueBarretogit/manga-tui";
     changelog = "https://github.com/josueBarretogit/manga-tui/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ isabelroses ];
+    maintainers = with lib.maintainers; [
+      isabelroses
+      youwen5
+    ];
     mainProgram = "manga-tui";
   };
 }
