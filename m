From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chirp: add ethancedwards8 to maintainer
Date: Fri, 21 Feb 2025 15:01:11 +0000
Message-ID: <383966.patch.0d88e04d08d5@nixpkgs.nixlore.dev>
In-Reply-To: <383966@nixpkgs.nixlore.dev>
References: <383966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383966/commits/0d88e04d08d5b130952ce4005cbeb6e6b0f28f94
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ch/chirp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ch/chirp/package.nix b/pkgs/by-name/ch/chirp/package.nix
index e025ea0e8dd4..7b2baefcc88c 100644
--- a/pkgs/by-name/ch/chirp/package.nix
+++ b/pkgs/by-name/ch/chirp/package.nix
@@ -80,6 +80,7 @@ python3Packages.buildPythonApplication {
       emantor
       wrmilling
       nickcao
+      ethancedwards8
     ];
     platforms = lib.platforms.unix;
   };
