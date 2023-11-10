From: "Paul Haerle" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/si/signal-export/package.nix
Date: Fri, 10 Nov 2023 19:54:26 +0000
Message-ID: <266722.patch.241d92f36621@nixpkgs.nixlore.dev>
In-Reply-To: <266722@nixpkgs.nixlore.dev>
References: <266722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266722/commits/241d92f36621f099dc421603e28b8d0c47fe3f18
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Félix <1219785+picnoir@users.noreply.github.com>
---
 pkgs/by-name/si/signal-export/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/signal-export/package.nix b/pkgs/by-name/si/signal-export/package.nix
index de0926c60794..d1e20fa68a0a 100644
--- a/pkgs/by-name/si/signal-export/package.nix
+++ b/pkgs/by-name/si/signal-export/package.nix
@@ -35,6 +35,6 @@ python3.pkgs.buildPythonApplication rec {
     description = "Export your Signal chats to markdown files with attachments.";
     platforms = platforms.unix;
     license = licenses.mit;
-    maintainers = with maintainers; [ phaer ];
+    maintainers = with maintainers; [ phaer picnoir ];
   };
 }
