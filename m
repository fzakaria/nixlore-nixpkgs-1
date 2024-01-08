From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/v4/v4l2-to-ndi/package.nix
Date: Mon, 08 Jan 2024 11:31:29 +0000
Message-ID: <279586.patch.7c9ed8196298@nixpkgs.nixlore.dev>
In-Reply-To: <279586@nixpkgs.nixlore.dev>
References: <279586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279586/commits/7c9ed8196298b2016ddb23e84824c05550623a1a
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/by-name/v4/v4l2-to-ndi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/v4/v4l2-to-ndi/package.nix b/pkgs/by-name/v4/v4l2-to-ndi/package.nix
index 52a57927659c..4912c362692b 100644
--- a/pkgs/by-name/v4/v4l2-to-ndi/package.nix
+++ b/pkgs/by-name/v4/v4l2-to-ndi/package.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation {
       pinpox
       MayNiklas
     ];
-    mainProgram = "v4l2-to-ndi";
+    mainProgram = "v4l2ndi";
     platforms = platforms.linux;
   };
 }
