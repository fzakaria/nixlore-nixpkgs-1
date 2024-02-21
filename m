From: "Ethan Turkeltaub" <ethan.turkeltaub@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] credo: add `meta.mainProgram`
Date: Wed, 21 Feb 2024 15:07:16 +0000
Message-ID: <290445.patch.7936e7cca68c@nixpkgs.nixlore.dev>
In-Reply-To: <290445@nixpkgs.nixlore.dev>
References: <290445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290445/commits/7936e7cca68c94ee62705aaf151d8794e0e4a89c
X-GitHub-Login: ethnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/credo/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/beam-modules/credo/default.nix b/pkgs/development/beam-modules/credo/default.nix
index 76a82ded443d..1526f8b8ba1d 100644
--- a/pkgs/development/beam-modules/credo/default.nix
+++ b/pkgs/development/beam-modules/credo/default.nix
@@ -56,5 +56,6 @@ beamPackages.mixRelease rec {
     platforms = platforms.unix;
     license = licenses.mit;
     maintainers = with lib.maintainers; [ ethnt ];
+    mainProgram = "credo";
   };
 }
