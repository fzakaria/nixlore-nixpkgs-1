From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] golly: replace reference to perl540 with perl
Date: Thu, 17 Oct 2024 14:07:46 +0000
Message-ID: <349288.patch.209aeadfbd5e@nixpkgs.nixlore.dev>
In-Reply-To: <349288@nixpkgs.nixlore.dev>
References: <349288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349288/commits/209aeadfbd5eab33e0319d5047369e83293f8f88
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9f4dc284f9e9..4cec1f474386 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36830,7 +36830,6 @@ with pkgs;
         curl
       ];
     });
-    perl = perl540;
   };
 
   megam = callPackage ../applications/science/misc/megam {
