From: "Asherah Connor" <ashe@kivikakk.ee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] comrak: add kivikakk as maintainer
Date: Tue, 26 Nov 2024 06:23:18 +0000
Message-ID: <359197.patch.54e1724fff85@nixpkgs.nixlore.dev>
In-Reply-To: <359197@nixpkgs.nixlore.dev>
References: <359197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359197/commits/54e1724fff85063ae28118dad2491b44a36ec6b7
X-GitHub-Login: kivikakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm the upstream author/maintainer and would like to keep it up to date!
---
 pkgs/by-name/co/comrak/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/comrak/package.nix b/pkgs/by-name/co/comrak/package.nix
index 05eee8cc8136..5324b2e5daaa 100644
--- a/pkgs/by-name/co/comrak/package.nix
+++ b/pkgs/by-name/co/comrak/package.nix
@@ -19,6 +19,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/kivikakk/comrak";
     changelog = "https://github.com/kivikakk/comrak/blob/${version}/changelog.txt";
     license = licenses.bsd2;
-    maintainers = with maintainers; [ figsoda ];
+    maintainers = with maintainers; [ figsoda kivikakk ];
   };
 }
