From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] asciinema_3: add myself as maintainer
Date: Fri, 09 May 2025 03:51:21 +0000
Message-ID: <405467.patch.9858731a2033@nixpkgs.nixlore.dev>
In-Reply-To: <405467@nixpkgs.nixlore.dev>
References: <405467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405467/commits/9858731a2033e97dbb2d2d48d36745f83595f033
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asciinema_3/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/as/asciinema_3/package.nix b/pkgs/by-name/as/asciinema_3/package.nix
index 5bea69b85368..6b9b4de833ad 100644
--- a/pkgs/by-name/as/asciinema_3/package.nix
+++ b/pkgs/by-name/as/asciinema_3/package.nix
@@ -56,7 +56,10 @@ let
       '';
       license = with lib.licenses; [ gpl3Plus ];
       mainProgram = "asciinema";
-      maintainers = with lib.maintainers; [ jiriks74 ];
+      maintainers = with lib.maintainers; [
+        jiriks74
+        llakala
+      ];
     };
   };
 in
