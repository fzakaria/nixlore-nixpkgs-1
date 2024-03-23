From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update pkgs/by-name/md/mdk3-master/package.nix
Date: Sat, 23 Mar 2024 22:13:50 +0000
Message-ID: <298469.patch.a1844fe929a1@nixpkgs.nixlore.dev>
In-Reply-To: <298469@nixpkgs.nixlore.dev>
References: <298469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298469/commits/a1844fe929a1531f7e32781ac33317f36b94393a
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Peder Bergebakken Sundt <pbsds@hotmail.com>
---
 pkgs/by-name/md/mdk3-master/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/md/mdk3-master/package.nix b/pkgs/by-name/md/mdk3-master/package.nix
index 473e339ef4d1..e694093b9f88 100644
--- a/pkgs/by-name/md/mdk3-master/package.nix
+++ b/pkgs/by-name/md/mdk3-master/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/charlesxsh/mdk3-master/blob/${src.rev}/CHANGELOG";
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ pinpox ];
-    mainProgram = "mdk3-master";
+    mainProgram = "mdk3";
     platforms = platforms.all;
   };
 }
