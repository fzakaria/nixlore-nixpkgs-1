From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] viddy: add phanirithvij as maintainer
Date: Tue, 20 Aug 2024 16:01:44 +0000
Message-ID: <336100.patch.6f525d927858@nixpkgs.nixlore.dev>
In-Reply-To: <336100@nixpkgs.nixlore.dev>
References: <336100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336100/commits/6f525d927858e10a973945b06403e345ced1c3aa
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/tools/misc/viddy/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/viddy/default.nix b/pkgs/tools/misc/viddy/default.nix
index 2f23f77b166e..f35947339db7 100644
--- a/pkgs/tools/misc/viddy/default.nix
+++ b/pkgs/tools/misc/viddy/default.nix
@@ -24,7 +24,10 @@ buildGoModule rec {
     description = "Modern watch command";
     homepage = "https://github.com/sachaos/viddy";
     license = licenses.mit;
-    maintainers = with maintainers; [ j-hui ];
+    maintainers = with maintainers; [
+      j-hui
+      phanirithvij
+    ];
     mainProgram = "viddy";
   };
 }
