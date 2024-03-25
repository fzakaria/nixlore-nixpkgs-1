From: "Jarod Liu" <liuyuanzhi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dool: platforms -> linux
Date: Mon, 25 Mar 2024 02:29:53 +0000
Message-ID: <298814.patch.91535f6020ef@nixpkgs.nixlore.dev>
In-Reply-To: <298814@nixpkgs.nixlore.dev>
References: <298814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298814/commits/91535f6020ef754b0cfd3f20d8b5dd4c202554e2
X-GitHub-Login: jarod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dool only support linux not darwin
---
 pkgs/tools/system/dool/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/dool/default.nix b/pkgs/tools/system/dool/default.nix
index b312e0a363c1..fc0da53123ca 100644
--- a/pkgs/tools/system/dool/default.nix
+++ b/pkgs/tools/system/dool/default.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/scottchiefbaker/dool/blob/${src.rev}/ChangeLog";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ figsoda ];
-    platforms = platforms.unix;
+    platforms = platforms.linux;
     mainProgram = "dool";
   };
 }
