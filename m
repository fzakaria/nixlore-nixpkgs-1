From: "Vladyslav M." <dywedir@gra.red>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wf-recorder: add dywedir to maintainers
Date: Sun, 25 Aug 2024 12:03:15 +0000
Message-ID: <337230.patch.48cbe1b96af7@nixpkgs.nixlore.dev>
In-Reply-To: <337230@nixpkgs.nixlore.dev>
References: <337230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337230/commits/48cbe1b96af7d5dbe2d8e4b66ae6f60d9c01bfcb
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/wf-recorder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/wf-recorder/default.nix b/pkgs/applications/video/wf-recorder/default.nix
index 2f802548bf0e..b432da32f6f1 100644
--- a/pkgs/applications/video/wf-recorder/default.nix
+++ b/pkgs/applications/video/wf-recorder/default.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     inherit (src.meta) homepage;
     changelog = "https://github.com/ammen99/wf-recorder/releases/tag/v${version}";
     license = licenses.mit;
-    maintainers = [ ];
+    maintainers = with maintainers; [ dywedir ];
     platforms = platforms.linux;
     mainProgram = "wf-recorder";
   };
