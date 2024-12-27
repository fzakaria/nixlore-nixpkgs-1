From: "crop" <crop_tech@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update faust2.nix
Date: Fri, 27 Dec 2024 07:16:06 +0000
Message-ID: <368498.patch.d359dcf55a8d@nixpkgs.nixlore.dev>
In-Reply-To: <368498@nixpkgs.nixlore.dev>
References: <368498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368498/commits/d359dcf55a8d0b69357f0b956133ab151c3cc9b5
X-GitHub-Login: crop2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/faust/faust2.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/faust/faust2.nix b/pkgs/applications/audio/faust/faust2.nix
index f255b33e9663..b9bb561fd791 100644
--- a/pkgs/applications/audio/faust/faust2.nix
+++ b/pkgs/applications/audio/faust/faust2.nix
@@ -31,7 +31,7 @@ let
     owner = "grame-cncm";
     repo = "faust";
     rev = version;
-    hash = "";
+    hash = "sha256-C2EOd85idiSKKnWYcfoUFMuCQHB36d3CkrYVNNYmotw=";
     fetchSubmodules = true;
   };
 
