From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wtfutil: add xiaoxiangmoe as maintainer
Date: Sat, 01 Mar 2025 17:08:42 +0000
Message-ID: <386150.patch.f6a0f156dfca@nixpkgs.nixlore.dev>
In-Reply-To: <386150@nixpkgs.nixlore.dev>
References: <386150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386150/commits/f6a0f156dfcaca1bdf6de46907a0c813e3c277de
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wt/wtfutil/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wt/wtfutil/package.nix b/pkgs/by-name/wt/wtfutil/package.nix
index 0648c72d9504..0713eb96a996 100644
--- a/pkgs/by-name/wt/wtfutil/package.nix
+++ b/pkgs/by-name/wt/wtfutil/package.nix
@@ -42,7 +42,10 @@ buildGoModule rec {
     homepage = "https://wtfutil.com/";
     changelog = "https://github.com/wtfutil/wtf/raw/v${version}/CHANGELOG.md";
     license = licenses.mpl20;
-    maintainers = with maintainers; [ kalbasit ];
+    maintainers = with maintainers; [
+      xiaoxiangmoe
+      kalbasit
+    ];
     mainProgram = "wtfutil";
     platforms = platforms.linux ++ platforms.darwin;
   };
