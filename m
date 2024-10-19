From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opengist: add phanirithvij as maintainer
Date: Sat, 19 Oct 2024 07:20:40 +0000
Message-ID: <349718.patch.5d5243fb98a1@nixpkgs.nixlore.dev>
In-Reply-To: <349718@nixpkgs.nixlore.dev>
References: <349718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349718/commits/5d5243fb98a1a3828b7ac56331e75be2f2339c0b
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/op/opengist/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opengist/package.nix b/pkgs/by-name/op/opengist/package.nix
index c19fc6fcc702..ef8c6f5b8232 100644
--- a/pkgs/by-name/op/opengist/package.nix
+++ b/pkgs/by-name/op/opengist/package.nix
@@ -85,7 +85,7 @@ buildGoModule {
     license = lib.licenses.agpl3Only;
     changelog = "https://github.com/thomiceli/opengist/blob/master/CHANGELOG.md";
     platforms = lib.platforms.unix;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ phanirithvij ];
     mainProgram = "opengist";
   };
 }
