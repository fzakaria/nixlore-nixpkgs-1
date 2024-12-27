From: "crop" <crop_tech@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update faust2.nix
Date: Fri, 27 Dec 2024 07:16:04 +0000
Message-ID: <368498.patch.dd15b518dc84@nixpkgs.nixlore.dev>
In-Reply-To: <368498@nixpkgs.nixlore.dev>
References: <368498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368498/commits/dd15b518dc8415f37facf2c5948599fdb6da4b8e
X-GitHub-Login: crop2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/faust/faust2.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/faust/faust2.nix b/pkgs/applications/audio/faust/faust2.nix
index 1c9d45fb7b3d..f255b33e9663 100644
--- a/pkgs/applications/audio/faust/faust2.nix
+++ b/pkgs/applications/audio/faust/faust2.nix
@@ -31,7 +31,7 @@ let
     owner = "grame-cncm";
     repo = "faust";
     rev = version;
-    hash = "88fbe13e3de48c1affe74b08ee91db146826c6cac47102c0fe1def81e60e8c65";
+    hash = "";
     fetchSubmodules = true;
   };
 
